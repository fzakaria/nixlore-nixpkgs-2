From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcre: fix hardwired reference to /usr/bin/file in configure
Date: Thu, 31 Mar 2022 07:36:34 +0000
Message-ID: <166539.patch.23252440fa36@nixpkgs.nixlore.dev>
In-Reply-To: <166539@nixpkgs.nixlore.dev>
References: <166539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166539/commits/23252440fa369105f210e004f8209c84f851f3f4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configure script that ships with pcre expects to be able to use
"file", via the hardwired path "/usr/bin/file".  When cross-compiling
in a sandboxed build this will cause it to mis-detect the ability to
create shared libraries.

Let's fix this, and perform the substitution only for cross compiles,
in order to avoid a mass-rebuild.

Currently this problem is preventing Hydra from generating the
bootstrap tarball for mips64el-linux-gnuabi64.
---
 pkgs/development/libraries/pcre/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index 5fc8d496ba91..0b9959f20fec 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -1,4 +1,5 @@
 { lib, stdenv, fetchurl
+, buildPackages
 , pcre, windows ? null
 , variant ? null
 }:
@@ -20,6 +21,16 @@ stdenv.mkDerivation rec {
 
   outputs = [ "bin" "dev" "out" "doc" "man" ];
 
+  # The configure script that ships with pcre expects to be able to
+  # use "file", and has the path hardwired to "/usr/bin/file".  When
+  # cross-compiling this will cause it to mis-detect the ability to
+  # create shared libraries.  This substitution is performed only for
+  # cross-compilation in order to avoid a mass-rebuild.
+  preConfigure = if stdenv.hostPlatform == stdenv.buildPlatform
+                  then null
+                  else ''substituteInPlace configure \
+                         --replace "/usr/bin/file" "${buildPackages.file}/bin/file"'';
+
   # Disable jit on Apple Silicon, https://github.com/zherczeg/sljit/issues/51
   configureFlags = optional (!stdenv.hostPlatform.isRiscV && !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)) "--enable-jit" ++ [
     "--enable-unicode-properties"
