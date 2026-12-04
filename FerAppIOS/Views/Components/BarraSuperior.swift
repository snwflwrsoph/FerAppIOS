import SwiftUI

struct BarraFER: ViewModifier {
    let onBusqueda: () -> Void
    let onNotificaciones: () -> Void

    func body(content: Content) -> some View {
        content
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                logoItem
                ToolbarItemGroup(placement: .navigationBarTrailing) {
                    Button(action: onBusqueda) {
                        Image(systemName: "magnifyingglass")
                    }
                    .accessibilityLabel("Buscar anuncios")
                    Button(action: onNotificaciones) {
                        Image(systemName: "bell")
                    }
                    .accessibilityLabel("Notificaciones")
                }
            }
            .toolbarBackground(Color.ferAzulBarra, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .tint(.white)
    }

    @ToolbarContentBuilder
    private var logoItem: some ToolbarContent {
        if #available(iOS 26, *) {
            ToolbarItem(placement: .navigationBarLeading) {
                logo
            }
            .sharedBackgroundVisibility(.hidden)
        } else {
            ToolbarItem(placement: .navigationBarLeading) {
                logo
            }
        }
    }

    private var logo: some View {
        Image("FERLogo")
            .resizable()
            .scaledToFit()
            .frame(width: 50, height: 50)
    }
}

extension View {
    func barraFER(onBusqueda: @escaping () -> Void, onNotificaciones: @escaping () -> Void) -> some View {
        modifier(BarraFER(onBusqueda: onBusqueda, onNotificaciones: onNotificaciones))
    }
}
