From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] edk2: pull upstream brotli fix for gcc-11
Date: Mon, 01 Nov 2021 16:11:32 +0000
Message-ID: <144137.patch.3a61903dbce0@nixpkgs.nixlore.dev>
In-Reply-To: <144137@nixpkgs.nixlore.dev>
References: <144137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144137/commits/3a61903dbce06d6543d74f6e4820010c014d96cd
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the patch build on gcc-11 failed as:

    $ nix build --impure --expr 'with import <nixpkgs> {}; edk2.override { stdenv = gcc11Stdenv; }'
    brotli/c/dec/decode.c:2034:14: error:
      argument 4 of type 'uint8_t *' {aka 'unsigned char *'} declared as a pointer [-Werror=vla-parameter]
      2034 |     uint8_t* decoded_buffer) {
           |     ~~~~~~~~~^~~~~~~~~~~~~~

While at it switched to fetchFromGitHub.
---
 pkgs/development/compilers/edk2/default.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
index aaf59ca1ef57..71341ee081bd 100644
--- a/pkgs/development/compilers/edk2/default.nix
+++ b/pkgs/development/compilers/edk2/default.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   clangStdenv,
-  fetchgit,
+  fetchFromGitHub,
   fetchpatch,
   libuuid,
   python3,
@@ -39,12 +39,27 @@ edk2 = buildStdenv.mkDerivation {
   version = "202108";
 
   # submodules
-  src = fetchgit {
+  src = fetchFromGitHub {
     url = "https://github.com/tianocore/edk2";
+    owner = "tianocore";
+    repo = "edk2";
     rev = "edk2-stable${edk2.version}";
+    fetchSubmodules = true;
     sha256 = "1ps244f7y43afxxw6z95xscy24f9mpp8g0mfn90rd4229f193ba2";
   };
 
+  patches = [
+    # Pull upstream fix for gcc-11 build.
+    (fetchpatch {
+      name = "gcc-11-vla.patch";
+      url = "https://github.com/google/brotli/commit/0a3944c8c99b8d10cc4325f721b7c273d2b41f7b.patch";
+      sha256 = "10c6ibnxh4f8lrh9i498nywgva32jxy2c1zzvr9mcqgblf9d19pj";
+      # Apply submodule patch to subdirectory: "a/" -> "BaseTools/Source/C/BrotliCompress/brotli/"
+      stripLen = 1;
+      extraPrefix = "BaseTools/Source/C/BrotliCompress/brotli/";
+    })
+  ];
+
   buildInputs = [ libuuid pythonEnv ];
 
   makeFlags = [ "-C BaseTools" ]
