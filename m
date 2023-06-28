From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] haskell.packages.ghc96.taffybar: Fix build with blunt force
Date: Wed, 28 Jun 2023 17:49:42 +0000
Message-ID: <240387.patch.689ff4fd8f94@nixpkgs.nixlore.dev>
In-Reply-To: <240387@nixpkgs.nixlore.dev>
References: <240387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240387/commits/689ff4fd8f947974e836a08162b0c429ea420d82
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This applies the Cabal pkgconfig workaround to taffybar and all of its
pkgconfig-using dependencies.

A typical example of the build error looks like this:

  Package libpcre2-8 was not found in the pkg-config search path.
---
 .../configuration-ghc-9.6.x.nix               | 33 ++++++++++++++++---
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index 6d6a2a8964ed..0aa995c8506d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -189,10 +189,35 @@ self: super: {
     gi-cairo-connector          # mtl <2.3
   ;
 
-  # Apply workaround for Cabal 3.8 bug https://github.com/haskell/cabal/issues/8455
-  # by making `pkg-config --static` happy. Note: Cabal 3.9 is also affected, so
-  # the GHC 9.6 configuration may need similar overrides eventually.
-  X11-xft = __CabalEagerPkgConfigWorkaround super.X11-xft;
+  # Apply workaround for Cabal 3.9 bug https://github.com/haskell/cabal/issues/8455
+  # by making `pkg-config --static` happy. Note: Cabal 3.8 is also affected, so
+  # the GHC 9.4 configuration needs similar overrides.
+  inherit (pkgs.lib.mapAttrs (_: __CabalEagerPkgConfigWorkaround) super)
+    X11-xft
+    cairo
+    gi-atk
+    gi-cairo
+    gi-cairo-render
+    gi-dbusmenu
+    gi-dbusmenugtk3
+    gi-gdk
+    gi-gdkpixbuf
+    gi-gdkx11
+    gi-gio
+    gi-glib
+    gi-gmodule
+    gi-gobject
+    gi-gtk
+    gi-harfbuzz
+    gi-pango
+    gi-xlib
+    glib
+    gtk-sni-tray
+    haskell-gi
+    haskell-gi-base
+    pango
+    taffybar
+  ;
 
   # Pending text-2.0 support https://github.com/gtk2hs/gtk2hs/issues/327
   gtk = doJailbreak super.gtk;
