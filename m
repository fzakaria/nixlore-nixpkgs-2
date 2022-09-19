From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo: add patches for CVE-2022-36113 and CVE-2022-36114
Date: Mon, 19 Sep 2022 02:57:07 +0000
Message-ID: <191875.patch.50f8f34b154c@nixpkgs.nixlore.dev>
In-Reply-To: <191875@nixpkgs.nixlore.dev>
References: <191875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191875/commits/50f8f34b154c9c875c2233da9714bd0b37818c78
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/cargo.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 01b219714382..c40954f6d6f0 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, pkgsHostHost
-, file, curl, pkg-config, python3, openssl, cmake, zlib
+, fetchpatch, file, curl, pkg-config, python3, openssl, cmake, zlib
 , installShellFiles, makeWrapper, cacert, rustPlatform, rustc
 , CoreFoundation, Security
 }:
@@ -8,6 +8,19 @@ rustPlatform.buildRustPackage {
   pname = "cargo";
   inherit (rustc) version src;
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2022-36113.patch";
+      url = "https://raw.githubusercontent.com/rust-lang/wg-security-response/4bbe734e6404ece6f4e85027564f8995d4ab70e0/patches/CVE-2022-36113/0001-CVE-2022-36113-avoid-unpacking-.cargo-ok-from-the-cr.patch";
+      hash = "sha256-ioPwKnzVbvycxZ8kysqZ7D3MH8A3lXpPdYJNbl14u5w=";
+    })
+    (fetchpatch {
+      name = "CVE-2022-36114.patch";
+      url = "https://raw.githubusercontent.com/rust-lang/wg-security-response/4bbe734e6404ece6f4e85027564f8995d4ab70e0/patches/CVE-2022-36114/0001-CVE-2022-36114-limit-the-maximum-unpacked-size-of-a-.patch";
+      hash = "sha256-T85mBRC2guhBiytsYOUpSX9IMUgMymFcGyQurK+Q9Jg=";
+    })
+  ];
+
   # the rust source tarball already has all the dependencies vendored, no need to fetch them again
   cargoVendorDir = "vendor";
   buildAndTestSubdir = "src/tools/cargo";
