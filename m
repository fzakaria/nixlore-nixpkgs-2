From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] Override dolphin to keep the environment clean
Date: Sun, 17 Sep 2023 13:08:31 +0000
Message-ID: <255675.patch.02d2ebab3d42@nixpkgs.nixlore.dev>
In-Reply-To: <255675@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675/commits/02d2ebab3d42c5e1b53780e39c2efe55318d6cf0
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/dolphin.nix | 29 +++++++++++++++++++----------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
index d4a552fd2ed0..81b7cc05ba6e 100644
--- a/nixos/modules/programs/dolphin.nix
+++ b/nixos/modules/programs/dolphin.nix
@@ -5,11 +5,21 @@ with lib;
 let
   cfg = config.programs.dolphin;
 
-  # This is needed to select the custom theme
-  dolphin-stylized = pkgs.writeShellScriptBin "dolphin" ''
-    export QT_STYLE_OVERRIDE="${cfg.style}"
-    exec -a ${lib.getExe pkgs.libsForQt5.dolphin}
-  '';
+  dolphin-stylized = pkgs.libsForQt5.dolphin.overrideAttrs (finalAttrs: previousAttrs: {
+    buildInputs = (previousAttrs.buildInputs or []) ++ [
+      pkgs.libsForQt5.konsole # for terminal panel
+    ] ++ cfg.extraPackages
+    ++ cfg.stylePackages;
+
+    nativeBuildInputs = (previousAttrs.nativeBuildInputs or []) ++ [
+      pkgs.makeBinaryWrapper
+    ];
+
+    # This is needed to select the custom theme
+    postInstall = ''
+      wrapProgram $out/bin/dolphin --set-default QT_STYLE_OVERRIDE "${cfg.style}"
+    '';
+  });
 in
 {
   meta.maintainers = with maintainers; [ MakiseKurisu ];
@@ -77,11 +87,10 @@ in
   };
 
   config = mkIf cfg.enable {
-    environment = {
-      # This is needed to have Konsole colorscheme files available in Dolphin
-      pathsToLink = [
-        "/share/konsole"
-      ];
+
+    environment.systemPackages = [
+      dolphin-stylized
+    ];
 
     # for mounting hard drives
     services.udisks2.enable = lib.mkDefault true;
