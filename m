From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcov: pull upstream port to binutils-2.39
Date: Sat, 17 Sep 2022 19:53:53 +0000
Message-ID: <191702.patch.52277c1e0af1@nixpkgs.nixlore.dev>
In-Reply-To: <191702@nixpkgs.nixlore.dev>
References: <191702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191702/commits/52277c1e0af1822d279ec0f2306da8ba51526e0d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/analysis/kcov/default.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/analysis/kcov/default.nix b/pkgs/development/tools/analysis/kcov/default.nix
index 922524ac4d5b..6a0fb74af51f 100644
--- a/pkgs/development/tools/analysis/kcov/default.nix
+++ b/pkgs/development/tools/analysis/kcov/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , cmake
 , pkg-config
 , zlib
@@ -8,9 +9,7 @@
 , elfutils
 , python3
 , libiberty
-# TODO: switch back to latest versions when upstream ports
-# to binutils-2.39: https://github.com/SimonKagstrom/kcov/issues/381
-, libopcodes_2_38
+, libopcodes
 , runCommand
 , gcc
 , rustc
@@ -29,10 +28,20 @@ let
         sha256 = "sha256-6LoIo2/yMUz8qIpwJVcA3qZjjF+8KEM1MyHuyHsQD38=";
       };
 
+      patches = [
+        # Pull upstream patch for binutils-2/39 support:
+        #   https://github.com/SimonKagstrom/kcov/pull/383
+        (fetchpatch {
+          name = "binutils-2.39.patch";
+          url = "https://github.com/SimonKagstrom/kcov/commit/fd1a4fd2f02cee49afd74e427e38c61b89154582.patch";
+          hash = "sha256-licQkC8qDg2i6No3j0yKEU6i+Owi4lhrnfGvETkzz7w=";
+        })
+      ];
+
       preConfigure = "patchShebangs src/bin-to-c-source.py";
       nativeBuildInputs = [ cmake pkg-config python3 ];
 
-      buildInputs = [ curl zlib elfutils libiberty libopcodes_2_38 ];
+      buildInputs = [ curl zlib elfutils libiberty libopcodes ];
 
       strictDeps = true;
 
