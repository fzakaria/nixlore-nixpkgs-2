From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pytorch: disable building of tests
Date: Sat, 10 Apr 2021 06:24:36 +0000
Message-ID: <118964.patch.209f4678f263@nixpkgs.nixlore.dev>
In-Reply-To: <118964@nixpkgs.nixlore.dev>
References: <118964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118964/commits/209f4678f2639ead6b93a3a61687ab2b8166f1ea
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- We do not run them.
- The test binaries are installed into site-packages by default.
---
 pkgs/development/python-modules/pytorch/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
index 225bba02c61c..1c0cc1b24f3a 100644
--- a/pkgs/development/python-modules/pytorch/default.nix
+++ b/pkgs/development/python-modules/pytorch/default.nix
@@ -164,6 +164,9 @@ in buildPythonPackage rec {
   BUILD_NAMEDTENSOR = setBool true;
   BUILD_DOCS = setBool buildDocs;
 
+  # We only do an imports check, so do not build tests either.
+  BUILD_TEST = setBool false;
+
   USE_MKL = setBool (blas.implementation == "mkl");
 
   # Unlike MKL, oneDNN (née MKLDNN) is FOSS, so we enable support for
