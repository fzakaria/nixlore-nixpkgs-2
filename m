From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsMusl.libxcrypt: fix build
Date: Sat, 01 Oct 2022 14:25:08 +0000
Message-ID: <193913.patch.ff8794f1b56c@nixpkgs.nixlore.dev>
In-Reply-To: <193913@nixpkgs.nixlore.dev>
References: <193913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193913/commits/ff8794f1b56cc756ecd17787bebc4ba2bf03a168
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxcrypt/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
index 782655ef5ee0..eadf6f91e1e0 100644
--- a/pkgs/development/libraries/libxcrypt/default.nix
+++ b/pkgs/development/libraries/libxcrypt/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoconf, automake, libtool, pkg-config, perl }:
+{ lib, stdenv, fetchFromGitHub, autoconf, automake, libtool, pkg-config, perl, fetchpatch }:
 
 stdenv.mkDerivation rec {
   pname = "libxcrypt";
@@ -11,6 +11,16 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-Ohf+RCOXnoCxAFnXXV9e2TCqpfZziQl+FGJTGDSQTF0=";
   };
 
+  patches = [
+    # Fix for tests on musl is being upstreamed:
+    # https://github.com/besser82/libxcrypt/pull/157
+    # Applied in all environments to prevent patchrot
+    (fetchpatch {
+      url = "https://github.com/besser82/libxcrypt/commit/a4228faa0b96986abc076125cf97d352a063d92f.patch";
+      sha256 = "sha256-iGNz8eer6OkA0yR74WisE6GbFTYyXKw7koXl/R7DhVE=";
+    })
+  ];
+
   preConfigure = ''
     patchShebangs autogen.sh
     ./autogen.sh
