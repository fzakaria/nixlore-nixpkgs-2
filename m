From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fclones-gui: 0.1.4 -> 0.2.0
Date: Wed, 28 Jun 2023 14:16:46 +0000
Message-ID: <240349.patch.23883ba31bda@nixpkgs.nixlore.dev>
In-Reply-To: <240349@nixpkgs.nixlore.dev>
References: <240349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240349/commits/23883ba31bda506da3a5148691878b6f79ebba99
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pkolaczk/fclones-gui/compare/v0.1.4...v0.2.0

Changelog: https://github.com/pkolaczk/fclones-gui/releases/tag/v0.2.0
---
 pkgs/tools/misc/fclones/gui.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/fclones/gui.nix b/pkgs/tools/misc/fclones/gui.nix
index 2652b674e39b..7b2d063d45b7 100644
--- a/pkgs/tools/misc/fclones/gui.nix
+++ b/pkgs/tools/misc/fclones/gui.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "fclones-gui";
-  version = "0.1.4";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "pkolaczk";
     repo = "fclones-gui";
     rev = "v${version}";
-    hash = "sha256-zJ5TqFmvUL1nKR8E+jGR4K6OGHJ4ckRky+bdKW0T30s=";
+    hash = "sha256-ad7wyoCjSQ8i6c+4IorImqAY2Q6pwBtI2JkkbkGa46U=";
   };
 
-  cargoHash = "sha256-QT4ZxjarPkEqJLKPsGAaMIaSUmKWZ1xtxWMe2uXaUek=";
+  cargoHash = "sha256-7+I0Tj+DcrItU2apB1iMiYiTv9AeDparke86HkJNF3A=";
 
   nativeBuildInputs = [
     pkg-config
@@ -36,6 +36,15 @@ rustPlatform.buildRustPackage rec {
     darwin.apple_sdk_11_0.frameworks.IOKit
   ];
 
+  postInstall = ''
+    substituteInPlace snap/gui/fclones-gui.desktop \
+      --replace Exec=fclones-gui Exec=$out/bin/fclones-gui \
+      --replace 'Icon=''${SNAP}/meta/gui/fclones-gui.png' Icon=fclones-gui
+
+    install -Dm444 snap/gui/fclones-gui.desktop -t $out/share/applications
+    install -Dm444 snap/gui/fclones-gui.png -t $out/share/pixmaps
+  '';
+
   meta = with lib; {
     description = "Interactive duplicate file remover";
     homepage = "https://github.com/pkolaczk/fclones-gui";
