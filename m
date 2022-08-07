From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] EBTKS: create patch to fix build on Darwin aarch64
Date: Sun, 07 Aug 2022 20:25:53 +0000
Message-ID: <185593.patch.a2f3aa4bab5a@nixpkgs.nixlore.dev>
In-Reply-To: <185593@nixpkgs.nixlore.dev>
References: <185593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185593/commits/a2f3aa4bab5a43aa8e5515a42dcce91335c0f6bc
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/biology/EBTKS/default.nix       | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/biology/EBTKS/default.nix b/pkgs/development/libraries/science/biology/EBTKS/default.nix
index 2a832fc7c37a..5c56656c4e5f 100644
--- a/pkgs/development/libraries/science/biology/EBTKS/default.nix
+++ b/pkgs/development/libraries/science/biology/EBTKS/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, libminc }:
+{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake, libminc }:
 
 stdenv.mkDerivation rec {
   pname = "EBTKS";
@@ -11,6 +11,15 @@ stdenv.mkDerivation rec {
     sha256 = "1a1qw6i47fs1izx60l1ysabpmyx9j5sjnbdv8b47wi2xcc9i3hpq";
   };
 
+  patches = [
+    # Fixes compilation for Darwin aarch64 by using the isfinite macro instead
+    # of the finite function, which has been removed from libSystem.
+    (fetchpatch {
+      url = "https://github.com/BIC-MNI/EBTKS/pull/7/commits/03a0ef93ae274314e31c029ebb9dcaf06d19fc1e.patch";
+      sha256 = "IeNCUGn0VrAh4Z32ShjGDwWCYmwhXiP1+0VcyiGg8t8=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [ libminc ];
 
