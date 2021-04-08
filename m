From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib3mf: patch CVE-2021-21882
Date: Thu, 08 Apr 2021 18:58:22 +0000
Message-ID: <118841.patch.c73ee4b3c025@nixpkgs.nixlore.dev>
In-Reply-To: <118841@nixpkgs.nixlore.dev>
References: <118841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118841/commits/c73ee4b3c02551db2840eab0fb8b60631d1e06d1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A use-after-free vulnerability exists in the NMR::COpcPackageReader::releaseZIP() functionality of 3MF Consortium lib3mf 2.0.0. A specially crafted 3MF file can lead to code execution. An attacker can provide a malicious file to trigger this vulnerability.
---
 pkgs/development/libraries/lib3mf/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/lib3mf/default.nix b/pkgs/development/libraries/lib3mf/default.nix
index 5d1894da5799..772eddcc5560 100644
--- a/pkgs/development/libraries/lib3mf/default.nix
+++ b/pkgs/development/libraries/lib3mf/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, cmake, ninja, libuuid, libossp_uuid, gtest }:
+{ stdenv, fetchFromGitHub, fetchpatch, cmake, ninja, libuuid, libossp_uuid, gtest }:
 
 stdenv.mkDerivation rec {
   pname = "lib3mf";
@@ -11,6 +11,14 @@ stdenv.mkDerivation rec {
     sha256 = "11wpk6n9ga2p57h1dcrp37w77mii0r7r6mlrgmykf7rvii1rzgqd";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2021-21772.patch";
+      url = "https://github.com/3MFConsortium/lib3mf/commit/6ac5f521f0a3e9f100814f515e380859c9a6ec46.patch";
+      sha256 = "1ry1ij8d4bhs6gs85p0s80r4vydv33w32aapbxw2f12wxcw0wbhk";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ninja ];
 
   buildInputs = if stdenv.isDarwin then [ libossp_uuid ] else [ libuuid ];
