From: "Nikola Knezevic" <nikola.knezevic@imc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix: make Espanso.app on darwin
Date: Wed, 07 Jun 2023 07:36:50 +0000
Message-ID: <236412.patch.98477c827dec@nixpkgs.nixlore.dev>
In-Reply-To: <236412@nixpkgs.nixlore.dev>
References: <236412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236412/commits/98477c827decc6210e6ec6e6a6e092bd09556e6e
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change creates an app on darwin, as this is expected on the
platform.
---
 pkgs/applications/office/espanso/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
index 30bea3e55bd4..180e0f96aeb9 100644
--- a/pkgs/applications/office/espanso/default.nix
+++ b/pkgs/applications/office/espanso/default.nix
@@ -105,10 +105,24 @@ rustPlatform.buildRustPackage rec {
     xdotool
   ];
 
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    substituteInPlace scripts/create_bundle.sh --replace target/mac/ $out/Applications/
+    patchShebangs scripts/create_bundle.sh
+    substituteInPlace espanso/src/res/macos/Info.plist \
+      --replace "<string>espanso</string>" "<string>${placeholder "out"}/Applications/Espanso.app/Contents/MacOS/espanso</string>"
+    substituteInPlace espanso/src/res/macos/com.federicoterzi.espanso.plist \
+      --replace "<string>/Applications/Espanso.app/Contents/MacOS/espanso</string>" "<string>${placeholder "out"}/Applications/Espanso.app/Contents/MacOS/espanso</string>" \
+      --replace "<string>/usr/bin" "<string>${placeholder "out"}/bin:/usr/bin"
+    substituteInPlace espanso/src/path/macos.rs  espanso/src/path/linux.rs \
+      --replace '"/usr/local/bin/espanso"' '"${placeholder "out"}/bin/espanso"'
+  '';
+
   # Some tests require networking
   doCheck = false;
 
-  postInstall = ''
+  postInstall = if stdenv.isDarwin then ''
+    EXEC_PATH=$out/bin/espanso BUILD_ARCH=current ${stdenv.shell} ./scripts/create_bundle.sh
+  '' else ''
     wrapProgram $out/bin/espanso \
       --prefix PATH : ${lib.makeBinPath (
         lib.optionals stdenv.isLinux [
