From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.python-ipmi: fix invalid specifier
Date: Sun, 23 Apr 2023 10:23:43 +0000
Message-ID: <227767.patch.b32e668a9cc0@nixpkgs.nixlore.dev>
In-Reply-To: <227767@nixpkgs.nixlore.dev>
References: <227767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227767/commits/b32e668a9cc0095a8bc4640ef935f0f550a3b154
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-ipmi/default.nix          | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-ipmi/default.nix b/pkgs/development/python-modules/python-ipmi/default.nix
index 22ccc599ebdb..1f65e5b6e3cc 100644
--- a/pkgs/development/python-modules/python-ipmi/default.nix
+++ b/pkgs/development/python-modules/python-ipmi/default.nix
@@ -11,15 +11,22 @@
 buildPythonPackage rec {
   pname = "python-ipmi";
   version = "0.5.4";
+  format = "setuptools";
+
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "kontron";
     repo = pname;
-    rev = version;
+    rev = "refs/tags/${version}";
     hash = "sha256-IXEq3d1nXGEndciQw2MJ1Abc0vmEYez+k6aWGSWEzWA=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "version=version," "version='${version}',"
+  '';
+
   propagatedBuildInputs = [
     future
   ];
@@ -30,7 +37,9 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [ "pyipmi" ];
+  pythonImportsCheck = [
+    "pyipmi"
+  ];
 
   meta = with lib; {
     description = "Python IPMI Library";
