From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: override python limit on int<->str conversions
Date: Thu, 15 Sep 2022 15:58:28 +0000
Message-ID: <191348.patch.551a4ab37c33@nixpkgs.nixlore.dev>
In-Reply-To: <191348@nixpkgs.nixlore.dev>
References: <191348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191348/commits/551a4ab37c33afe1106820607a5524f2c045c3b1
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/sage/sage-src.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/science/math/sage/sage-src.nix b/pkgs/applications/science/math/sage/sage-src.nix
index 95da9b26e54e..974d6c161b5f 100644
--- a/pkgs/applications/science/math/sage/sage-src.nix
+++ b/pkgs/applications/science/math/sage/sage-src.nix
@@ -117,6 +117,14 @@ stdenv.mkDerivation rec {
     # 5.0 hits nixpkgs.
     # https://github.com/sphinx-doc/sphinx/pull/10372
     ./patches/docutils-0.18.1-deprecation.patch
+
+    # https://trac.sagemath.org/ticket/34506
+    (fetchSageDiff {
+      name = "python-unlimited-str-to-int-conversion.patch";
+      base = "9.7.rc1";
+      rev = "20f06e6eb4bdd093fe952911bb568f7ebf9141f1";
+      sha256 = "sha256-FiUJdE8FGBDBO27OFp1KY3ToRHOz4nDUjlDZ0bx9jyM=";
+    })
   ];
 
   patches = nixPatches ++ bugfixPatches ++ packageUpgradePatches;
