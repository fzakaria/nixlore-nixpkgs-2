From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcbor, pkgsi686Linux.libcbor: disable tests on 32-bit platforms
Date: Sat, 07 Jan 2023 18:30:51 +0000
Message-ID: <209530.patch.ccc9c0564792@nixpkgs.nixlore.dev>
In-Reply-To: <209530@nixpkgs.nixlore.dev>
References: <209530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209530/commits/ccc9c0564792c3cb8586ba29c74cc02d3c06a78a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream report: https://github.com/PJK/libcbor/issues/263
---
 pkgs/development/libraries/libcbor/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libcbor/default.nix b/pkgs/development/libraries/libcbor/default.nix
index 0ce631b49583..b84504aa5d9b 100644
--- a/pkgs/development/libraries/libcbor/default.nix
+++ b/pkgs/development/libraries/libcbor/default.nix
@@ -29,7 +29,12 @@ stdenv.mkDerivation (finalAttrs: {
     "-DBUILD_SHARED_LIBS=on"
   ] ++ lib.optional finalAttrs.doCheck "-DWITH_TESTS=ON";
 
-  doCheck = (!stdenv.hostPlatform.isStatic) && stdenv.hostPlatform == stdenv.buildPlatform;
+  # 2 tests are not 32-bit clean: overflow size_t:
+  #   https://github.com/PJK/libcbor/issues/263
+  doCheck =
+    !stdenv.hostPlatform.is32bit
+    && (!stdenv.hostPlatform.isStatic)
+    && stdenv.hostPlatform == stdenv.buildPlatform;
   checkInputs = [ cmocka ];
 
   passthru.tests = {
