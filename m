From: "Mikaela Allan" <me@mikaela.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxcrypt: prevent build failure on warnings
Date: Sun, 01 May 2022 15:59:39 +0000
Message-ID: <171151.patch.50aea6ef03bc@nixpkgs.nixlore.dev>
In-Reply-To: <171151@nixpkgs.nixlore.dev>
References: <171151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171151/commits/50aea6ef03bc8687444b54893837fe8a5c1071ea
X-GitHub-Login: mklca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream autoconf build system has a default setting that treats
compiler warnings as errors. While this can be useful for development
and maintenance it's not ideal for packaging and distribution: newer
versions of compilers may detect warnings that previous versions of the
compilers failed to detect and cause this package to fail to build.
---
 pkgs/development/libraries/libxcrypt/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
index 8bba9945abfe..782655ef5ee0 100644
--- a/pkgs/development/libraries/libxcrypt/default.nix
+++ b/pkgs/development/libraries/libxcrypt/default.nix
@@ -16,6 +16,10 @@ stdenv.mkDerivation rec {
     ./autogen.sh
   '';
 
+  configureFlags = [
+    "--disable-werror"
+  ];
+
   nativeBuildInputs = [ autoconf automake libtool pkg-config perl ];
 
   doCheck = true;
