From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] isl_0_11: add missing patch
Date: Fri, 19 Nov 2021 22:47:32 +0000
Message-ID: <146693.patch.78c430129486@nixpkgs.nixlore.dev>
In-Reply-To: <146693@nixpkgs.nixlore.dev>
References: <146693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146693/commits/78c43012948679a1d7f87c501df72a1e7871e031
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/isl/0.11.1.nix  | 1 +
 pkgs/development/libraries/isl/generic.nix | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/isl/0.11.1.nix b/pkgs/development/libraries/isl/0.11.1.nix
index e7c4b6cb390f..a11d9eca6a6e 100644
--- a/pkgs/development/libraries/isl/0.11.1.nix
+++ b/pkgs/development/libraries/isl/0.11.1.nix
@@ -4,4 +4,5 @@ import ./generic.nix {
     "https://src.fedoraproject.org/repo/pkgs/gcc/isl-0.11.1.tar.bz2/bce1586384d8635a76d2f017fb067cd2/isl-0.11.1.tar.bz2"
   ];
   sha256 = "13d9cqa5rzhbjq0xf0b2dyxag7pqa72xj9dhsa03m8ccr1a4npq9";
+  patches = [ ./fix-gcc-build.diff ];
 }
diff --git a/pkgs/development/libraries/isl/generic.nix b/pkgs/development/libraries/isl/generic.nix
index 2b61c3ab2008..eb6fe5f9cd69 100644
--- a/pkgs/development/libraries/isl/generic.nix
+++ b/pkgs/development/libraries/isl/generic.nix
@@ -2,6 +2,7 @@
 , urls
 , sha256
 , configureFlags ? []
+, patches ? []
 }:
 
 { lib, stdenv, fetchurl, gmp
@@ -14,6 +15,8 @@ stdenv.mkDerivation {
     inherit urls sha256;
   };
 
+  inherit patches;
+
   buildInputs = [ gmp ];
 
   inherit configureFlags;
