From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix.perl-bindings: fix build on aarch64-darwin
Date: Wed, 27 Jul 2022 20:59:30 +0000
Message-ID: <183146.patch.3668cba582fa@nixpkgs.nixlore.dev>
In-Reply-To: <183146@nixpkgs.nixlore.dev>
References: <183146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183146/commits/3668cba582fa260f2027a48f8543ff9c76329143
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ecd7a89a7baa43edc46003bbef604d68aaa6554d)
---
 pkgs/tools/package-management/nix/common.nix   | 2 +-
 pkgs/tools/package-management/nix/nix-perl.nix | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 25684ef3a7ae..0e724126f1a6 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -209,7 +209,7 @@ self = stdenv.mkDerivation {
   passthru = {
     inherit aws-sdk-cpp boehmgc;
 
-    perl-bindings = perl.pkgs.toPerlModule (callPackage ./nix-perl.nix { nix = self; });
+    perl-bindings = perl.pkgs.toPerlModule (callPackage ./nix-perl.nix { nix = self; inherit Security; });
   };
 };
 in self
diff --git a/pkgs/tools/package-management/nix/nix-perl.nix b/pkgs/tools/package-management/nix/nix-perl.nix
index 302d123a87d3..3c44dbdbe144 100644
--- a/pkgs/tools/package-management/nix/nix-perl.nix
+++ b/pkgs/tools/package-management/nix/nix-perl.nix
@@ -1,4 +1,5 @@
 { stdenv
+, lib
 , perl
 , pkg-config
 , curl
@@ -8,6 +9,7 @@
 , autoreconfHook
 , autoconf-archive
 , nlohmann_json
+, Security
 }:
 
 stdenv.mkDerivation {
@@ -16,6 +18,8 @@ stdenv.mkDerivation {
 
   postUnpack = "sourceRoot=$sourceRoot/perl";
 
+  buildInputs = lib.optional (stdenv.isDarwin) Security;
+
   # This is not cross-compile safe, don't have time to fix right now
   # but noting for future travellers.
   nativeBuildInputs = [
