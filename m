From: "Alexander Kiselyov" <aleksandr.kiselyov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] p4est: minor fixes to the derivation
Date: Fri, 08 Jul 2022 15:48:26 +0000
Message-ID: <180737.patch.46ec85599e40@nixpkgs.nixlore.dev>
In-Reply-To: <180737@nixpkgs.nixlore.dev>
References: <180737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180737/commits/46ec85599e406425daaf6e73d39072105ec0d354
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/p4est/default.nix          | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/science/math/p4est/default.nix b/pkgs/development/libraries/science/math/p4est/default.nix
index 55c0113733e6..9396a9144423 100644
--- a/pkgs/development/libraries/science/math/p4est/default.nix
+++ b/pkgs/development/libraries/science/math/p4est/default.nix
@@ -1,5 +1,8 @@
-{ lib, stdenv, fetchFromGitHub
-, autoreconfHook, pkg-config
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, pkg-config
 , p4est-withMetis ? true, metis
 , p4est-sc
 }:
@@ -34,8 +37,8 @@ stdenv.mkDerivation {
   preAutoreconf = ''
     echo "2.8.0" > .tarball-version
   '';
-  preConfigure = ''
-    ${if mpiSupport then "unset CC" else ""}
+  preConfigure = lib.optionalString mpiSupport ''
+    unset CC
   '';
 
   configureFlags = p4est-sc.configureFlags
