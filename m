From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "libsoup{,_3}: enable `separateDebugInfo`"
Date: Fri, 22 Sep 2023 13:10:12 +0000
Message-ID: <256690.patch.9b539d0ac89d@nixpkgs.nixlore.dev>
In-Reply-To: <256690@nixpkgs.nixlore.dev>
References: <256690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256690/commits/9b539d0ac89d31248e180114172eb7ff8c2256c6
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libsoup/3.x.nix     | 1 -
 pkgs/development/libraries/libsoup/default.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/libsoup/3.x.nix b/pkgs/development/libraries/libsoup/3.x.nix
index e616345b2a9c..13c7ccc30285 100644
--- a/pkgs/development/libraries/libsoup/3.x.nix
+++ b/pkgs/development/libraries/libsoup/3.x.nix
@@ -81,7 +81,6 @@ stdenv.mkDerivation rec {
 
   # HSTS tests fail.
   doCheck = false;
-  separateDebugInfo = true;
 
   postPatch = ''
     patchShebangs libsoup/
diff --git a/pkgs/development/libraries/libsoup/default.nix b/pkgs/development/libraries/libsoup/default.nix
index a0df67c8c999..eb99010fb85d 100644
--- a/pkgs/development/libraries/libsoup/default.nix
+++ b/pkgs/development/libraries/libsoup/default.nix
@@ -72,7 +72,6 @@ stdenv.mkDerivation rec {
   env.NIX_CFLAGS_COMPILE = "-lpthread";
 
   doCheck = false; # ERROR:../tests/socket-test.c:37:do_unconnected_socket_test: assertion failed (res == SOUP_STATUS_OK): (2 == 200)
-  separateDebugInfo = true;
 
   postPatch = ''
     # fixes finding vapigen when cross-compiling
