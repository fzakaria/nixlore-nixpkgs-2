From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix.perl-bindings: fix build on aarch64-darwin
Date: Mon, 25 Jul 2022 16:15:20 +0000
Message-ID: <182844.patch.ecd7a89a7baa@nixpkgs.nixlore.dev>
In-Reply-To: <182844@nixpkgs.nixlore.dev>
References: <182844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182844/commits/ecd7a89a7baa43edc46003bbef604d68aaa6554d
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/common.nix   | 2 +-
 pkgs/tools/package-management/nix/nix-perl.nix | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 4fa52a64d1e7..c2e9febea64d 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -213,7 +213,7 @@ self = stdenv.mkDerivation {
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
