From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/28] direnv: use shellPkgs
Date: Mon, 25 Jan 2021 12:11:01 +0000
Message-ID: <110762.patch.270b3afcff7d@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/270b3afcff7d6570f0ac34ddabda7d483b440a55
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/direnv/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/direnv/default.nix b/pkgs/tools/misc/direnv/default.nix
index 92f32a215a56..a4b4ef0ad356 100644
--- a/pkgs/tools/misc/direnv/default.nix
+++ b/pkgs/tools/misc/direnv/default.nix
@@ -1,5 +1,4 @@
 { lib, stdenv, fetchFromGitHub, buildGoModule, bash, fish, zsh }:
-
 buildGoModule rec {
   pname = "direnv";
   version = "2.31.0";
@@ -16,15 +15,25 @@ buildGoModule rec {
   # we have no bash at the moment for windows
   BASH_PATH =
     lib.optionalString (!stdenv.hostPlatform.isWindows)
-    "${bash}/bin/bash";
+      "${bash}/bin/bash";
 
   # replace the build phase to use the GNUMakefile instead
   buildPhase = ''
     make BASH_PATH=$BASH_PATH
   '';
 
+  outputs = [ "out" ] ++ map (sh: "${sh}_interactiveShellInit");
+  shells = [ "bash" "fish" "zsh" ];
+
   installPhase = ''
-    make install PREFIX=$out
+        make install PREFIX=$out
+        ${lib.concatMapStrings
+    (
+        sh: ''
+          $out/bin/direnv hook ${sh} > $${sh}_interactiveShellInit
+        ''
+      )
+    shells}
   '';
 
   checkInputs = [ fish zsh ];
