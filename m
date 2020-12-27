From: "ivanbrennan" <ivan.brennan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] nixos/xmonad: refactor let binding
Date: Sun, 27 Dec 2020 05:39:38 +0000
Message-ID: <107696.patch.c0c56fb565df@nixpkgs.nixlore.dev>
In-Reply-To: <107696@nixpkgs.nixlore.dev>
References: <107696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107696/commits/c0c56fb565dfb068e7e2eb609903063ed34968a8
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/xmonad.nix   | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
index 8f9cfa9022ce..07d8b1a2b3c4 100644
--- a/nixos/modules/services/x11/window-managers/xmonad.nix
+++ b/nixos/modules/services/x11/window-managers/xmonad.nix
@@ -12,15 +12,6 @@ let
                      [ self.xmonad-contrib self.xmonad-extras ];
   };
 
-  xmonad-config' = pkgs.writers.writeHaskellBin "xmonad" {
-    ghc = cfg.haskellPackages.ghc;
-    libraries = [ cfg.haskellPackages.xmonad ] ++
-                cfg.extraPackages cfg.haskellPackages ++
-                optionals cfg.enableContribAndExtras
-                (with cfg.haskellPackages; [ xmonad-contrib xmonad-extras ]);
-    inherit (cfg) ghcArgs;
-  } cfg.config;
-
   xmonad-config =
     let
       xmonadAndPackages = self: [ self.xmonad ] ++
@@ -28,11 +19,19 @@ let
                                 optionals cfg.enableContribAndExtras
                                 [ self.xmonad-contrib self.xmonad-extras ];
       xmonadEnv = cfg.haskellPackages.ghcWithPackages xmonadAndPackages;
+      configured = pkgs.writers.writeHaskellBin "xmonad" {
+        ghc = cfg.haskellPackages.ghc;
+        libraries = [ cfg.haskellPackages.xmonad ] ++
+                    cfg.extraPackages cfg.haskellPackages ++
+                    optionals cfg.enableContribAndExtras
+                    (with cfg.haskellPackages; [ xmonad-contrib xmonad-extras ]);
+        inherit (cfg) ghcArgs;
+      } cfg.config;
     in
       pkgs.runCommandLocal "xmonad" {
         nativeBuildInputs = [ pkgs.makeWrapper ];
       } ''
-        makeWrapper ${xmonad-config'}/bin/xmonad $out/bin/xmonad \
+        makeWrapper ${configured}/bin/xmonad $out/bin/xmonad \
           --set NIX_GHC "${xmonadEnv}/bin/ghc" \
           --set XMONAD_XMESSAGE "${pkgs.xorg.xmessage}/bin/xmessage"
       '';
