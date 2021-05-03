From: "Tal Walter" <talw10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cereal: add patch for CVE-2020-11105
Date: Mon, 03 May 2021 07:48:16 +0000
Message-ID: <121574.patch.e53d591a02d1@nixpkgs.nixlore.dev>
In-Reply-To: <121574@nixpkgs.nixlore.dev>
References: <121574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121574/commits/e53d591a02d13c8ec836f6a1c7d238f7dd4a31dc
X-GitHub-Login: talw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An issue was discovered in USC iLab cereal through 1.3.0. It employs
caching of std::shared_ptr values, using the raw pointer address as a
unique identifier. This becomes problematic if an std::shared_ptr
variable goes out of scope and is freed, and a new std::shared_ptr is
allocated at the same address. Serialization fidelity thereby becomes
dependent upon memory layout. In short, serialized std::shared_ptr
variables cannot always be expected to serialize back into their
original values. This can have any number of consequences, depending on
the context within which this manifests.

Fixes: CVE-2020-11105
---
 pkgs/development/libraries/cereal/default.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/cereal/default.nix b/pkgs/development/libraries/cereal/default.nix
index d2321175f8bd..8fb47ecb84b0 100644
--- a/pkgs/development/libraries/cereal/default.nix
+++ b/pkgs/development/libraries/cereal/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake }:
+{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake }:
 stdenv.mkDerivation rec {
   pname = "cereal";
   version = "1.3.0";
@@ -12,7 +12,20 @@ stdenv.mkDerivation rec {
     sha256 = "0hc8wh9dwpc1w1zf5lfss4vg5hmgpblqxbrpp1rggicpx9ar831p";
   };
 
-  cmakeFlagsArray = [ "-DJUST_INSTALL_CEREAL=yes" ];
+  patches = [
+    # https://nvd.nist.gov/vuln/detail/CVE-2020-11105
+    # serialized std::shared_ptr variables cannot always be expected to
+    # serialize back into their original values. This can have any number of
+    # consequences, depending on the context within which this manifests.
+    (fetchpatch {
+      name = "CVE-2020-11105.patch";
+      url =
+        "https://github.com/USCiLab/cereal/commit/3e8b9cab82dc4a596dc3bcfe7437946395ad782b.patch";
+      sha256 = "CIkbJ7bAN0MXBhTXQdoQKXUmY60/wQvsdn99FaWt31w=";
+    })
+  ];
+
+  cmakeFlags = [ "-DJUST_INSTALL_CEREAL=yes" ];
 
   meta = with lib; {
     description = "A header-only C++11 serialization library";
