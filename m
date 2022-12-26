From: "Lux" <lux@lux.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] align Nanosaur to build the same way as the new Nanosaur2
Date: Mon, 26 Dec 2022 23:16:22 +0000
Message-ID: <207881.patch.15d89c485f60@nixpkgs.nixlore.dev>
In-Reply-To: <207881@nixpkgs.nixlore.dev>
References: <207881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207881/commits/15d89c485f606b652e37c637ce3e0653ec50ee20
X-GitHub-Login: luxzeitlos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/nanosaur/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/nanosaur/default.nix b/pkgs/games/nanosaur/default.nix
index a841451db97c..c62fd3c5db72 100644
--- a/pkgs/games/nanosaur/default.nix
+++ b/pkgs/games/nanosaur/default.nix
@@ -12,22 +12,31 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ cmake makeWrapper ];
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+  ];
   buildInputs = [
     SDL2
   ];
 
   configurePhase = ''
+    runHook preConfigure
     cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
+    runHook postConfigure
   '';
 
   buildPhase = ''
+    runHook preBuild
     cmake --build build
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
     mv build $out
     makeWrapper $out/Nanosaur $out/bin/Nanosaur --chdir "$out"
+    runHook postInstall
   '';
 
   meta = with lib; {
