From: "Harrison Houghton" <hora.rhino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dapl, dapl-native: fix
Date: Sat, 16 Oct 2021 20:03:20 +0000
Message-ID: <141908.patch.78d619d9d5a0@nixpkgs.nixlore.dev>
In-Reply-To: <141908@nixpkgs.nixlore.dev>
References: <141908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141908/commits/78d619d9d5a0c9413bcf217e7b9cf3982541ad10
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Java sources contain APL characters as UTF-8, and javac needs to be
told to interpret them as such.
---
 pkgs/development/interpreters/dzaima-apl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/dzaima-apl/default.nix b/pkgs/development/interpreters/dzaima-apl/default.nix
index 956311584388..80458e1398ac 100644
--- a/pkgs/development/interpreters/dzaima-apl/default.nix
+++ b/pkgs/development/interpreters/dzaima-apl/default.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
     runHook preBuild
 
     patchShebangs --build ./build
+    substituteInPlace ./build \
+      --replace "javac" "javac -encoding utf8"
     ./build
   '' + lib.optionalString buildNativeImage ''
     native-image --report-unsupported-elements-at-runtime \
