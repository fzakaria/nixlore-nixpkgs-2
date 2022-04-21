From: "Congee" <congeec@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.tpm2-pytss: fix build 1.1.0
Date: Thu, 21 Apr 2022 17:50:08 +0000
Message-ID: <169611.patch.cca6307ae4f2@nixpkgs.nixlore.dev>
In-Reply-To: <169611@nixpkgs.nixlore.dev>
References: <169611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169611/commits/cca6307ae4f22177d47d9b9aebedbebb090f46bb
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tpm2-pytss/default.nix           | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
index 77f778b00102..82ae638cade6 100644
--- a/pkgs/development/python-modules/tpm2-pytss/default.nix
+++ b/pkgs/development/python-modules/tpm2-pytss/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, pythonOlder
+{ lib, buildPythonPackage, fetchPypi, pythonOlder, python3, python3Packages
 , pkg-config, swig
 , tpm2-tss
 , cryptography, ibm-sw-tpm2
@@ -7,22 +7,17 @@
 buildPythonPackage rec {
   pname = "tpm2-pytss";
 
-  # Last version on github is 0.2.4, but it looks
-  # like a mistake (it's missing commits from 0.1.9)
   version = "1.1.0";
   disabled = pythonOlder "3.5";
+  format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "sha256-O0d1b99/V8b3embg8veerTrJGSVb/prlPVb7qSHErdQ=";
   };
-  postPatch = ''
-    substituteInPlace tpm2_pytss/config.py --replace \
-      'SYSCONFDIR = CONFIG.get("sysconfdir", "/etc")' \
-      'SYSCONFDIR = "${tpm2-tss}/etc"'
-  '';
 
-  nativeBuildInputs = [ pkg-config swig ];
+  buildInputs = with python3.pkgs; [ pkgconfig asn1crypto ];
+  nativeBuildInputs = [ swig ];
   # The TCTI is dynamically loaded from tpm2-tss, we have to provide the library to the end-user
   propagatedBuildInputs = [ tpm2-tss ];
 
