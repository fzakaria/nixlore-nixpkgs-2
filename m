From: "ivanbrennan" <ivan.brennan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nixos/xmonad: refactor (eliminate duplicate code)
Date: Sun, 27 Dec 2020 05:39:39 +0000
Message-ID: <107696.patch.04bac14b1d5e@nixpkgs.nixlore.dev>
In-Reply-To: <107696@nixpkgs.nixlore.dev>
References: <107696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107696/commits/04bac14b1d5e786a2677802e111cb5d2760de143
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/xmonad.nix   | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
index 07d8b1a2b3c4..c24a4f5632c8 100644
--- a/nixos/modules/services/x11/window-managers/xmonad.nix
+++ b/nixos/modules/services/x11/window-managers/xmonad.nix
@@ -5,26 +5,22 @@ let
   inherit (lib) mkOption mkIf optionals literalExample;
   cfg = config.services.xserver.windowManager.xmonad;
 
+  ghcWithPackages = cfg.haskellPackages.ghcWithPackages;
+  packages = self: cfg.extraPackages self ++
+                   optionals cfg.enableContribAndExtras
+                   [ self.xmonad-contrib self.xmonad-extras ];
+
   xmonad-vanilla = pkgs.xmonad-with-packages.override {
-    ghcWithPackages = cfg.haskellPackages.ghcWithPackages;
-    packages = self: cfg.extraPackages self ++
-                     optionals cfg.enableContribAndExtras
-                     [ self.xmonad-contrib self.xmonad-extras ];
+    inherit ghcWithPackages packages;
   };
 
   xmonad-config =
     let
-      xmonadAndPackages = self: [ self.xmonad ] ++
-                                cfg.extraPackages self ++
-                                optionals cfg.enableContribAndExtras
-                                [ self.xmonad-contrib self.xmonad-extras ];
-      xmonadEnv = cfg.haskellPackages.ghcWithPackages xmonadAndPackages;
+      xmonadAndPackages = self: [ self.xmonad ] ++ packages self;
+      xmonadEnv = ghcWithPackages xmonadAndPackages;
       configured = pkgs.writers.writeHaskellBin "xmonad" {
         ghc = cfg.haskellPackages.ghc;
-        libraries = [ cfg.haskellPackages.xmonad ] ++
-                    cfg.extraPackages cfg.haskellPackages ++
-                    optionals cfg.enableContribAndExtras
-                    (with cfg.haskellPackages; [ xmonad-contrib xmonad-extras ]);
+        libraries = xmonadAndPackages cfg.haskellPackages;
         inherit (cfg) ghcArgs;
       } cfg.config;
     in
