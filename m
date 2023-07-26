From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] haskell.packages.ghc94.taffybar: apply pkgconfig workaround
Date: Wed, 26 Jul 2023 05:54:35 +0000
Message-ID: <245491.patch.b093e8fad1cd@nixpkgs.nixlore.dev>
In-Reply-To: <245491@nixpkgs.nixlore.dev>
References: <245491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245491/commits/b093e8fad1cdd442930f986eeb95a4ba85be5d92
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.4.x.nix       | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 7873c682f52e..6adf35543d0d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -120,7 +120,7 @@ in {
 
   # Apply workaround for Cabal 3.8 bug https://github.com/haskell/cabal/issues/8455
   # by making `pkg-config --static` happy. Note: Cabal 3.9 is also affected, so
-  # the GHC 9.6 configuration may need similar overrides eventually.
+  # the GHC 9.6 configuration shall need similar overrides.
   X11-xft = __CabalEagerPkgConfigWorkaround super.X11-xft;
   # Jailbreaks for https://github.com/gtk2hs/gtk2hs/issues/323#issuecomment-1416723309
   glib = __CabalEagerPkgConfigWorkaround (doJailbreak super.glib);
@@ -149,7 +149,12 @@ in {
   gi-soup = __CabalEagerPkgConfigWorkaround super.gi-soup;
   gio = __CabalEagerPkgConfigWorkaround super.gio;
   gtk = __CabalEagerPkgConfigWorkaround super.gtk;
-
-  # Cabal 3.8 bug workaround for applications using haskell-gi family of libraries
   termonad = __CabalEagerPkgConfigWorkaround super.termonad;
+  gi-cairo-render = __CabalEagerPkgConfigWorkaround super.gi-cairo-render;
+  gi-dbusmenu = __CabalEagerPkgConfigWorkaround super.gi-dbusmenu;
+  gi-dbusmenugtk3 = __CabalEagerPkgConfigWorkaround super.gi-dbusmenugtk3;
+  gi-gdkx11 = __CabalEagerPkgConfigWorkaround super.gi-gdkx11;
+  gi-xlib = __CabalEagerPkgConfigWorkaround super.gi-xlib;
+  gtk-sni-tray = __CabalEagerPkgConfigWorkaround super.gtk-sni-tray;
+  taffybar = __CabalEagerPkgConfigWorkaround super.taffybar;
 }
