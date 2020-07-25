From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] haskellPackages.termonad: Fix termonad to work with the latest gi-vte
Date: Sat, 25 Jul 2020 06:17:58 +0000
Message-ID: <93798.patch.737547d4042d@nixpkgs.nixlore.dev>
In-Reply-To: <93798@nixpkgs.nixlore.dev>
References: <93798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93798/commits/737547d4042dfd66e849661c9c287f0d2fea8a69
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix       | 14 ++++++++++++++
 .../haskell-modules/configuration-hackage2nix.yaml |  3 ++-
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8810444cce64..84c778d7f97f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1451,4 +1451,18 @@ self: super: {
     };
   };
 
+  termonad = super.termonad.overrideScope (self: super: {
+      gi-atk = self.gi-atk_2_0_22;
+      gi-cairo = self.gi-cairo_1_0_24;
+      gi-gdk = self.gi-gdk_3_0_23;
+      gi-gdkpixbuf = self.gi-gdkpixbuf_2_0_24;
+      gi-gio = self.gi-gio_2_0_27;
+      gi-glib = self.gi-glib_2_0_24;
+      gi-gobject = self.gi-gobject_2_0_23;
+      gi-gtk = self.gi-gtk_3_0_35;
+      gi-pango = self.gi-pango_1_0_23;
+      haskell-gi = self.haskell-gi_0_24_2;
+      haskell-gi-base = addBuildDepend self.haskell-gi-base_0_24_1 pkgs.gobject-introspection;
+  });
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index b0cce0cc6909..a84026f9c882 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2560,6 +2560,8 @@ extra-packages:
   - generic-deriving == 1.10.5.*        # new versions don't compile with GHC 7.10.x
   - ghc-check == 0.3.0.1                # only version compatible with ghcide 0.2.0
   - ghc-tcplugins-extra ==0.3.2         # required for polysemy-plugin 0.2.5.0
+  - gi-gdk ==3.0.23                     # required for gi-vte-2.91.27
+  - gi-gtk ==3.0.35                     # required for gi-vte-2.91.27
   - gloss < 1.9.3                       # new versions don't compile with GHC 7.8.x
   - haddock == 2.22.*                   # required on GHC 8.0.x
   - haddock == 2.23.*                   # required on GHC < 8.10.x
@@ -10208,7 +10210,6 @@ broken-packages:
   - termbox-bindings
   - terminal-text
   - termination-combinators
-  - termonad
   - termplot
   - terntup
   - terrahs
