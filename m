From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nghttp2: only run tests on GNU
Date: Thu, 17 Mar 2022 16:18:28 +0000
Message-ID: <164608.patch.0a37c78ad406@nixpkgs.nixlore.dev>
In-Reply-To: <164608@nixpkgs.nixlore.dev>
References: <164608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164608/commits/0a37c78ad406c5b1350d3fad015dd923946efb39
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes pkgsMusl.nghttp2.

Fixes: 32dbdc4388b ("nghttp2: 1.43.0 -> 1.47.0")
---
 pkgs/development/libraries/nghttp2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
index 4f22047c5a99..01df15c0a831 100644
--- a/pkgs/development/libraries/nghttp2/default.nix
+++ b/pkgs/development/libraries/nghttp2/default.nix
@@ -13,8 +13,8 @@
 , enableJemalloc ? false, jemalloc ? null
 , enablePython ? false, python ? null, cython ? null, ncurses ? null, setuptools ? null
 
-# Unit tests ; on Darwin CUnit brings an additional dependency on ncurses which is inconvenient here
-, enableTests ? (!stdenv.isDarwin), cunit ? null, tzdata ? null
+# Unit tests ; we have to set TZDIR, which is a GNUism.
+, enableTests ? stdenv.hostPlatform.isGnu, cunit ? null, tzdata ? null
 
 # downstream dependencies, for testing
 , curl
