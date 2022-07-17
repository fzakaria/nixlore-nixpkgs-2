From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/74] rnp: fix path in pkg-config file
Date: Sun, 17 Jul 2022 18:47:59 +0000
Message-ID: <181875.patch.d5f218a228a9@nixpkgs.nixlore.dev>
In-Reply-To: <181875@nixpkgs.nixlore.dev>
References: <181875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181875/commits/d5f218a228a9406286dc34b4e522c987fa48be50
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/rnp/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/tools/security/rnp/default.nix b/pkgs/tools/security/rnp/default.nix
index a18571c80404..63053a10095c 100644
--- a/pkgs/tools/security/rnp/default.nix
+++ b/pkgs/tools/security/rnp/default.nix
@@ -5,6 +5,7 @@
 , bzip2
 , cmake
 , fetchFromGitHub
+, fetchpatch
 , gnupg
 , gtest
 , json_c
@@ -24,6 +25,15 @@ stdenv.mkDerivation rec {
     sha256 = "u0etVslTBF9fBqnpVBofYsm0uC/eR6gO3lhwzqua5Qw=";
   };
 
+  # in master post 0.16.0, see https://github.com/rnpgp/rnp/issues/1835
+  patches = [
+    (fetchpatch {
+      name = "fix-pkg-config.patch";
+      url = "https://github.com/rnpgp/rnp/commit/de9856c94ea829cad277800ee03ec52e30993d8e.patch";
+      sha256 = "1vd83fva7lhmvqnvsrifqb2zdhfrbx84lf3l9i0hcph0k8h3ddx9";
+    })
+  ];
+
   buildInputs = [ zlib bzip2 json_c botan2 ];
 
   cmakeFlags = [
