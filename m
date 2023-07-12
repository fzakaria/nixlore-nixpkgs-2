From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] famistudio: 4.1.0 -> 4.1.1
Date: Wed, 12 Jul 2023 07:52:31 +0000
Message-ID: <243019.patch.99a726ba3ca3@nixpkgs.nixlore.dev>
In-Reply-To: <243019@nixpkgs.nixlore.dev>
References: <243019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243019/commits/99a726ba3ca33f7e7d79010b86e4b84d8e240e98
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/famistudio/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/famistudio/default.nix b/pkgs/applications/audio/famistudio/default.nix
index abd829a4a9ce..89d684523755 100644
--- a/pkgs/applications/audio/famistudio/default.nix
+++ b/pkgs/applications/audio/famistudio/default.nix
@@ -3,19 +3,20 @@
 , fetchzip
 , autoPatchelfHook
 , dotnet-runtime
-, libGL
+, ffmpeg
+, libglvnd
 , makeWrapper
 , openal
 }:
 
 stdenv.mkDerivation rec {
   pname = "famistudio";
-  version = "4.1.0";
+  version = "4.1.1";
 
   src = fetchzip {
     url = "https://github.com/BleuBleu/FamiStudio/releases/download/${version}/FamiStudio${lib.strings.concatStrings (lib.splitVersion version)}-LinuxAMD64.zip";
     stripRoot = false;
-    hash = "sha256-NLlOmoaYg7cExYFpzo/JnlhKm/AIBOJl4LrhYgqCI6c=";
+    hash = "sha256-fRNjboCfymBhr7Eg5ENnO1fchX0oTdeaJJ0SC3BKTVI=";
   };
 
   strictDeps = true;
@@ -27,7 +28,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     dotnet-runtime
-    libGL
+    ffmpeg
+    libglvnd
     openal
   ];
 
@@ -42,7 +44,8 @@ stdenv.mkDerivation rec {
 
     makeWrapper ${lib.getExe dotnet-runtime} $out/bin/famistudio \
       --add-flags $out/lib/famistudio/FamiStudio.dll \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libGL ]}
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libglvnd ]} \
+      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
 
     # Bundled openal lib freezes the application
     rm $out/lib/famistudio/libopenal32.so
