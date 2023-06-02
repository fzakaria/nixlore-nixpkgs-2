From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeromq: fix build on clang 16 and GCC 13
Date: Fri, 02 Jun 2023 01:19:00 +0000
Message-ID: <235503.patch.ba993de77745@nixpkgs.nixlore.dev>
In-Reply-To: <235503@nixpkgs.nixlore.dev>
References: <235503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235503/commits/ba993de77745fb2595379fabadb345fe99f68c2b
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a static assertion failure regarding rebinding an allocator on
clang 16. According to the source PR, this also affects GCC 13.
---
 pkgs/development/libraries/zeromq/4.x.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/zeromq/4.x.nix b/pkgs/development/libraries/zeromq/4.x.nix
index b37dfbdd7077..1c582c713f84 100644
--- a/pkgs/development/libraries/zeromq/4.x.nix
+++ b/pkgs/development/libraries/zeromq/4.x.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, asciidoc, pkg-config, libsodium
+{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake, asciidoc, pkg-config, libsodium
 , enableDrafts ? false }:
 
 stdenv.mkDerivation rec {
@@ -15,6 +15,14 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake asciidoc pkg-config ];
   buildInputs = [ libsodium ];
 
+  patches = [
+    # Fixes a static assertion failure regarding rebinding an allocator on clang 16 and GCC 13.
+    (fetchpatch {
+      url = "https://github.com/zeromq/libzmq/pull/4480.patch";
+      hash = "sha256-tSTYSrQzgnfbY/70QhPdOnpEXX05VAYwVYuW8P1LWf0=";
+    })
+  ];
+
   doCheck = false; # fails all the tests (ctest)
 
   cmakeFlags = lib.optional enableDrafts "-DENABLE_DRAFTS=ON";
