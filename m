From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/78] flutter: Use existing libdeflate derivation
Date: Sun, 13 Nov 2022 13:25:59 +0000
Message-ID: <201027.patch.1b2cac51b294@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/1b2cac51b2941b7e5bee2c10ce10de3f0fb7dc71
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flutter/packages/libdeflate/default.nix     | 17 -----------------
 pkgs/development/compilers/flutter/wrapper.nix  |  3 ++-
 2 files changed, 2 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/development/compilers/flutter/packages/libdeflate/default.nix

diff --git a/pkgs/development/compilers/flutter/packages/libdeflate/default.nix b/pkgs/development/compilers/flutter/packages/libdeflate/default.nix
deleted file mode 100644
index c0b3cabbc9d6..000000000000
--- a/pkgs/development/compilers/flutter/packages/libdeflate/default.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ stdenv, fetchFromGitHub, cmake }:
-
-stdenv.mkDerivation rec {
-  pname = "libdeflate";
-  version = "1.17";
-
-  src = fetchFromGitHub {
-    owner = "ebiggers";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-tKs8feGbeodOID8FPIUc/1LfBz1p0oN1Jfkv2OnA2qc=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  outputs = [ "bin" "dev" "out" ];
-}
diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
index 35514c9cf930..b2e545e4a44d 100644
--- a/pkgs/development/compilers/flutter/wrapper.nix
+++ b/pkgs/development/compilers/flutter/wrapper.nix
@@ -19,6 +19,7 @@
 , pango
 , libX11
 , xorgproto
+, libdeflate
 , zlib
 , cmake
 , ninja
@@ -47,7 +48,7 @@ let
     libepoxy
     pango
     libX11
-    (callPackage ./packages/libdeflate { })
+    libdeflate
   ];
 
   # Development packages required for compilation.
