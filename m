From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/24] php.extensions.openswoole: 4.12.0 -> 22.0.0
Date: Sat, 24 Dec 2022 18:36:48 +0000
Message-ID: <207605.patch.9501edfefb53@nixpkgs.nixlore.dev>
In-Reply-To: <207605@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605/commits/9501edfefb5363d5454ce0e9bea1007af78b5218
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/openswoole/default.nix       | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/php-packages/openswoole/default.nix b/pkgs/development/php-packages/openswoole/default.nix
index 4f2273321f2e..5c4a00976e05 100644
--- a/pkgs/development/php-packages/openswoole/default.nix
+++ b/pkgs/development/php-packages/openswoole/default.nix
@@ -1,17 +1,23 @@
-{ lib, stdenv, buildPecl, php, valgrind, pcre2 }:
+{ lib, stdenv, buildPecl, php, valgrind, pcre2, fetchFromGitHub }:
+
 let
   pname = "openswoole";
-  version = "4.12.0";
-in
-buildPecl {
-  inherit pname version;
+  version = "22.0.0";
+in buildPecl {
+  inherit version;
+  pname = "openswoole";
 
-  sha256 = "16fxwkjqihinzsmjbpzslf13m8yp0wnsqa2y5g0b07cf15g6qbny";
+  src = fetchFromGitHub {
+    owner = "openswoole";
+    repo = "swoole-src";
+    rev = "v${version}";
+    sha256 = "sha256-4Z7mBNGHXS/giSCmPpSyu9/99MEjCnoXgymDM/s1gk8=";
+  };
 
   buildInputs = [ pcre2 ] ++ lib.optionals (!stdenv.isDarwin) [ valgrind ];
 
   meta = with lib; {
-    changelog = "https://pecl.php.net/package/openswoole/${version}";
+    changelog = "https://github.com/openswoole/swoole-src/releases/tag/v${version}";
     description = "Coroutine-based concurrency library and high performance programmatic server for PHP";
     homepage = "https://www.openswoole.com/";
     license = licenses.asl20;
