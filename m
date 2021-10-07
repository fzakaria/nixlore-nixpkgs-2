From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Take a stab at using install
Date: Thu, 07 Oct 2021 09:24:34 +0000
Message-ID: <140847.patch.1f414a22071a@nixpkgs.nixlore.dev>
In-Reply-To: <140847@nixpkgs.nixlore.dev>
References: <140847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140847/commits/1f414a22071a47064965ba1acac6b561c5ca23cd
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/time-ghc-modules/default.nix         | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/time-ghc-modules/default.nix b/pkgs/development/tools/time-ghc-modules/default.nix
index aa3aa43df02d..0c595daf2248 100644
--- a/pkgs/development/tools/time-ghc-modules/default.nix
+++ b/pkgs/development/tools/time-ghc-modules/default.nix
@@ -28,20 +28,20 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     cp ./time-ghc-modules $out/bin/time-ghc-modules
     wrapProgram $out/bin/time-ghc-modules --prefix PATH : ${lib.makeBinPath [ sqlite python3 coreutils findutils gnused ]} \
-                                          --set PROCESS_SCRIPT $out/lib/scripts/process \
-                                          --set HTML_FILE $out/lib/dist/index.html
+                                          --set PROCESS_SCRIPT $out/lib/process \
+                                          --set HTML_FILE $out/lib/index.html
+  '';
 
-    mkdir -p $out/lib/scripts
-    cp ./scripts/process $out/lib/scripts/process
+  installPhase = ''
+    runHook preInstall
 
-    mkdir -p $out/lib/dist
-    cp ./dist/index.html $out/lib/dist/index.html
+    mkdir -p $out/lib
+    install -m 444 ./dist/index.html $out/lib
+    install ./scripts/process $out/lib
 
-    runHook postBuild
+    runHook postInstall
   '';
 
-  dontInstall = true;
-
   meta = with lib; {
     description = "Analyze GHC .dump-timings files";
     homepage = "https://github.com/codedownio/time-ghc-modules";
