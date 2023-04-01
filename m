From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sosreport: 4.3 -> 4.4
Date: Sat, 01 Apr 2023 00:49:25 +0000
Message-ID: <224151.patch.ffccdcb0acea@nixpkgs.nixlore.dev>
In-Reply-To: <224151@nixpkgs.nixlore.dev>
References: <224151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224151/commits/ffccdcb0acea2239df7b6bb6146538db7e31f2fa
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0df169a62a587a93f7231361cfe6897af85bf4c3)
---
 .../logging/sosreport/default.nix             | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/logging/sosreport/default.nix b/pkgs/applications/logging/sosreport/default.nix
index eb4f812767ad..8f4d06939f01 100644
--- a/pkgs/applications/logging/sosreport/default.nix
+++ b/pkgs/applications/logging/sosreport/default.nix
@@ -1,36 +1,33 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , gettext
+, magic
 , pexpect
+, pyyaml
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "sosreport";
-  version = "4.3";
+  version = "4.4";
 
   src = fetchFromGitHub {
     owner = "sosreport";
     repo = "sos";
     rev = version;
-    sha256 = "sha256-fLEYRRQap7xqSyUU9MAV8cxxYKydHjn8J147VTXSf78=";
+    sha256 = "sha256-xbL/4CmDnygiL/u3Jsa6fAkO4YfklDzuFMsxSGy1Ra4=";
   };
 
-  patches = [
-    (fetchpatch {
-      # fix sos --help
-      url = "https://github.com/sosreport/sos/commit/ac4eb48fa35c13b99ada41540831412480babf8d.patch";
-      sha256 = "sha256-6ZRoDDZN2KkHTXOKuHTAquB/HTIUppodmx83WxxYFP0=";
-    })
-  ];
-
   nativeBuildInputs = [
     gettext
   ];
 
   propagatedBuildInputs = [
+    magic
     pexpect
+    pyyaml
+    setuptools
   ];
 
   # requires avocado-framework 94.0, latest version as of writing is 96.0
