From: "Tristan Pemble" <tpemble@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix Swoole PHP extension on Darwin by marking Valgrind as an optional dependency
Date: Tue, 17 Aug 2021 21:57:55 +0000
Message-ID: <134549.patch.4d84ca88ce54@nixpkgs.nixlore.dev>
In-Reply-To: <134549@nixpkgs.nixlore.dev>
References: <134549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134549/commits/4d84ca88ce54544b2e1d1b6f32a7a142f14fabe9
X-GitHub-Login: tristanpemble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/swoole/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/swoole/default.nix b/pkgs/development/php-packages/swoole/default.nix
index c9ec1b3938f0..a6687922bc17 100644
--- a/pkgs/development/php-packages/swoole/default.nix
+++ b/pkgs/development/php-packages/swoole/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPecl, php, valgrind, pcre2 }:
+{ lib, stdenv, buildPecl, php, valgrind, pcre2 }:
 
 buildPecl {
   pname = "swoole";
@@ -6,7 +6,7 @@ buildPecl {
   version = "4.6.7";
   sha256 = "107wp403z8skkqrcm240vyyy6wqx5a4v2bqhlshlknyi14r2v165";
 
-  buildInputs = [ valgrind pcre2 ];
+  buildInputs = [ pcre2 ] ++ lib.optionals (!stdenv.isDarwin) [ valgrind ];
   internalDeps = lib.optionals (lib.versionOlder php.version "7.4") [ php.extensions.hash ];
 
   doCheck = true;
