From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-toolchain: Update runtime dependencies
Date: Sat, 02 Oct 2021 12:29:53 +0000
Message-ID: <140270.patch.ca714eb1d656@nixpkgs.nixlore.dev>
In-Reply-To: <140270@nixpkgs.nixlore.dev>
References: <140270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140270/commits/ca714eb1d65688a61cbab7846ac195858e1e22c2
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the build option `installExtraPackages`, which allows switching
between a "basic" and an "extended" toolchain. This option is set to
true by default adding additional packages to propagatedBuildInputs.
These packages are essential to make the toolchain fully functional.
Most developers and users will need them. For some usecases, these
packages might not be needed. So this option can be set to false.

This includes:

  * git
  * ncurses
  * pkg-config
  * python3Minimal

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../tools/misc/coreboot-toolchain/default.nix | 26 ++++++++++++++++---
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index bd5a6d778126..5a6a947b6e0a 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -1,6 +1,18 @@
-{ callPackage, fetchgit, lib, stdenvNoCC
-, bison, curl, git, perl
-, flex, gnat11, zlib
+{ bison
+, callPackage
+, curl
+, fetchgit
+, flex
+, git
+, gnat11
+, lib
+, ncurses
+, perl
+, pkg-config
+, python3Minimal
+, stdenvNoCC
+, zlib
+, installExtraPackages ? true
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -13,8 +25,14 @@ stdenvNoCC.mkDerivation rec {
     sha256 = "00xr74yc0kj9rrqa1a8b7bih865qlp9i4zs67ysavkfrjrwwssxm";
   };
 
-  nativeBuildInputs = [ bison curl git perl ];
+  nativeBuildInputs = [ bison curl perl ];
   buildInputs = [ flex gnat11 zlib ];
+  propagatedBuildInputs = lib.optionals installExtraPackages [
+    git
+    ncurses
+    pkg-config
+    python3Minimal
+  ];
 
   enableParallelBuilding = true;
   dontConfigure = true;
