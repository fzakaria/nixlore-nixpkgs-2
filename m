From: "Congee" <congeec@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup! python3Packages.tpm2-pytss: fix build 1.1.0
Date: Thu, 21 Apr 2022 17:50:09 +0000
Message-ID: <169611.patch.c13574626d32@nixpkgs.nixlore.dev>
In-Reply-To: <169611@nixpkgs.nixlore.dev>
References: <169611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169611/commits/c13574626d32e77524adb2bd667f2581c2cfc2cc
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tpm2-pytss/default.nix | 6 +++---
 pkgs/top-level/python-packages.nix                     | 4 +++-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
index 82ae638cade6..732648c9ee4a 100644
--- a/pkgs/development/python-modules/tpm2-pytss/default.nix
+++ b/pkgs/development/python-modules/tpm2-pytss/default.nix
@@ -1,5 +1,5 @@
-{ lib, buildPythonPackage, fetchPypi, pythonOlder, python3, python3Packages
-, pkg-config, swig
+{ lib, buildPythonPackage, fetchPypi, pythonOlder
+, pkgconfig, asn1crypto, swig
 , tpm2-tss
 , cryptography, ibm-sw-tpm2
 }:
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     sha256 = "sha256-O0d1b99/V8b3embg8veerTrJGSVb/prlPVb7qSHErdQ=";
   };
 
-  buildInputs = with python3.pkgs; [ pkgconfig asn1crypto ];
+  buildInputs = [ pkgconfig asn1crypto ];
   nativeBuildInputs = [ swig ];
   # The TCTI is dynamically loaded from tpm2-tss, we have to provide the library to the end-user
   propagatedBuildInputs = [ tpm2-tss ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0dde52a978d9..a5c4ce6297f6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10218,7 +10218,9 @@ in {
 
   tox = callPackage ../development/python-modules/tox { };
 
-  tpm2-pytss = callPackage ../development/python-modules/tpm2-pytss { };
+  tpm2-pytss = callPackage ../development/python-modules/tpm2-pytss {
+    inherit asn1crypto pkgconfig;
+  };
 
   tqdm = callPackage ../development/python-modules/tqdm { };
 
