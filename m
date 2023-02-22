From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/78] python310Packages.cryptography: Apply patch for CVE-2023-23931
Date: Wed, 22 Feb 2023 21:37:46 +0000
Message-ID: <217748.patch.c53a5b3795a1@nixpkgs.nixlore.dev>
In-Reply-To: <217748@nixpkgs.nixlore.dev>
References: <217748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217748/commits/c53a5b3795a109efa6450699e8141308f79686e0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/advisories/GHSA-w7pp-m8wf-vj6r
---
 .../python-modules/cryptography/default.nix            | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index c80e9a119941..ed9498deca4d 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -3,6 +3,7 @@
 , callPackage
 , buildPythonPackage
 , fetchPypi
+, fetchpatch
 , rustPlatform
 , setuptools-rust
 , openssl
@@ -35,6 +36,15 @@ buildPythonPackage rec {
     hash = "sha256-HbPYB6FJMfoxf5ZDVpXZ7Dhr57hLYYzGHPpdCLCuM9c=";
   };
 
+  patches = [
+    (fetchpatch {
+      # https://github.com/advisories/GHSA-w7pp-m8wf-vj6r
+      name = "CVE-2023-23931.patch";
+      url = "https://github.com/pyca/cryptography/commit/94a50a9731f35405f0357fa5f3b177d46a726ab3.patch";
+      hash = "sha256-Tc7yHQdY6zEYHlaZ75yh+L6OOos6VDXgLNPS5dttiUY=";
+    })
+  ];
+
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     sourceRoot = "${pname}-${version}/${cargoRoot}";
