From: "paretoOptimalDev" <paretooptimal@mailfence.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libuv: apply patch fixing musl libc dlerror test expectation
Date: Sat, 03 Sep 2022 20:56:34 +0000
Message-ID: <189650.patch.3d109a257196@nixpkgs.nixlore.dev>
In-Reply-To: <189650@nixpkgs.nixlore.dev>
References: <189650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189650/commits/3d109a257196985b20a049dafa6d9de9634a88e8
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #189180
---
 pkgs/development/libraries/libuv/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
index a350cd378bce..795e86555671 100644
--- a/pkgs/development/libraries/libuv/default.nix
+++ b/pkgs/development/libraries/libuv/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, autoconf, automake, libtool, pkg-config, ApplicationServices, CoreServices }:
+{ stdenv, lib, fetchFromGitHub, fetchpatch, autoconf, automake, libtool, pkg-config, ApplicationServices, CoreServices, pkgsStatic }:
 
 stdenv.mkDerivation rec {
   version = "1.44.2";
@@ -54,6 +54,15 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ automake autoconf libtool pkg-config ];
   buildInputs = lib.optionals stdenv.isDarwin [ ApplicationServices CoreServices ];
+  patches = [
+    # Fix tests for statically linked variant
+    # upstream PR is https://github.com/libuv/libuv/pull/3735
+    (fetchpatch {
+          url = "https://patch-diff.githubusercontent.com/raw/libuv/libuv/pull/3735.patch";
+          sha256 = "sha256-6XsjrseD8a+ny887EKOX0NmHocLMXGf2YL13vkNHUZ0=";
+        })
+  ];
+  passthru.tests.static = pkgsStatic.libuv;
 
   preConfigure = ''
     LIBTOOLIZE=libtoolize ./autogen.sh
