From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_python3Packages.python-utils:_3.1.0_=E2=86=92_3.3.3?=
Date: Fri, 01 Jul 2022 20:37:39 +0000
Message-ID: <179842.patch.002e147b1030@nixpkgs.nixlore.dev>
In-Reply-To: <179842@nixpkgs.nixlore.dev>
References: <179842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179842/commits/002e147b103041e8ac2a0785a8232796f6451714
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-utils/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-utils/default.nix b/pkgs/development/python-modules/python-utils/default.nix
index 3a47e107df6e..3fb825df95bc 100644
--- a/pkgs/development/python-modules/python-utils/default.nix
+++ b/pkgs/development/python-modules/python-utils/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, loguru
 , pytestCheckHook
 , six
 , pytest-mypy
@@ -8,14 +9,13 @@
 
 buildPythonPackage rec {
   pname = "python-utils";
-  version = "3.1.0";
+  version = "3.3.3";
 
   src = fetchFromGitHub {
     owner = "WoLpH";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-+NgcVIDM9f2OKBpJNWlSyFxEONltPWJSWIu400/5RkQ=
-";
+    hash = "sha256-U6yamXbG8CUrNnFmGTBpHUelZSgoaNyB2CdUSH9WdMA=";
   };
 
   # disable coverage and linting
@@ -25,6 +25,7 @@ buildPythonPackage rec {
   '';
 
   propagatedBuildInputs = [
+    loguru
     six
   ];
 
