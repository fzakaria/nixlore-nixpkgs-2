From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libkml: fix tests on darwin
Date: Fri, 25 Sep 2020 19:12:28 +0000
Message-ID: <98782.patch.3c3346ec20fd@nixpkgs.nixlore.dev>
In-Reply-To: <98782@nixpkgs.nixlore.dev>
References: <98782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98782/commits/3c3346ec20fdf05e0f49a3298e6550b7e6e80acd
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin tests require rpath setup for libs in build dir

(cherry picked from commit 357014e09c37776283b7dd6e2662c6f102e1b68b)
---
 pkgs/development/libraries/libkml/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libkml/default.nix b/pkgs/development/libraries/libkml/default.nix
index d619101c2331..690d9b9801ca 100644
--- a/pkgs/development/libraries/libkml/default.nix
+++ b/pkgs/development/libraries/libkml/default.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DBUILD_TESTING=ON"
+  # Darwin tests require rpath for libs in build dir
+  ] ++ stdenv.lib.optional stdenv.isDarwin [
+    "-DCMAKE_SKIP_BUILD_RPATH=OFF"
   ];
 
   buildInputs = [
