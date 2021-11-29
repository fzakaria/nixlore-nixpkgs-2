From: "tilcreator" <tilcreator@tc-j.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode: add useWayland option
Date: Mon, 29 Nov 2021 22:12:27 +0000
Message-ID: <147945.patch.e0967a7ef285@nixpkgs.nixlore.dev>
In-Reply-To: <147945@nixpkgs.nixlore.dev>
References: <147945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147945/commits/e0967a7ef285eabecb9ad8026f554af40ca5a581
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/vscodium.nix                     | 4 +---
 pkgs/applications/editors/vscode/generic.nix | 6 ++++--
 pkgs/applications/editors/vscode/vscode.nix  | 4 +++-
 3 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/vscodium.nix b/nixos/tests/vscodium.nix
index 43a0d61c856f..147fb9475f44 100644
--- a/nixos/tests/vscodium.nix
+++ b/nixos/tests/vscodium.nix
@@ -4,9 +4,7 @@ let
       imports = [ ./common/wayland-cage.nix ];
 
       services.cage.program = ''
-        ${pkgs.vscodium}/bin/codium \
-          --enable-features=UseOzonePlatform \
-          --ozone-platform=wayland
+        ${pkgs.vscodium.override { useWayland = true; }}/bin/codium
       '';
 
       fonts.fonts = with pkgs; [ dejavu_fonts ];
diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index f5cbb2b473b0..fa5e3325a004 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -103,8 +103,10 @@ let
       sed -i "/ELECTRON=/iVSCODE_PATH='$out/lib/vscode'" "$out/bin/${executableName}"
       grep -q "VSCODE_PATH='$out/lib/vscode'" "$out/bin/${executableName}" # check if sed succeeded
 
-      substituteInPlace "$out/bin/${executableName}" \
-        --replace '"$ELECTRON" "$CLI"' '"$ELECTRON" "$CLI"${lib.optionalString useWayland " --enable-features=UseOzonePlatform --ozone-platform=wayland"}'
+      ${lib.optionalString useWayland ''
+        wrapProgram $out/bin/${executableName} --add-flags \
+          "--enable-features=UseOzonePlatform --ozone-platform=wayland"
+      ''}
     '') + ''
       runHook postInstall
     '';
diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 082979605f7b..5b4bf99cb648 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, callPackage, fetchurl, isInsiders ? false }:
+{ stdenv, lib, callPackage, fetchurl, isInsiders ? false, useWayland ? false }:
 
 let
   inherit (stdenv.hostPlatform) system;
@@ -22,6 +22,8 @@ let
   }.${system};
 in
   callPackage ./generic.nix rec {
+    inherit useWayland;
+
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
     version = "1.62.3";
