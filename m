From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] takethetime: fetch from PyPI and disable checks
Date: Tue, 23 May 2023 23:15:58 +0000
Message-ID: <233694.patch.d74a5ddf44b1@nixpkgs.nixlore.dev>
In-Reply-To: <233694@nixpkgs.nixlore.dev>
References: <233694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233694/commits/d74a5ddf44b1e59a91ebf7ec9859482a2b030cef
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, we built the package from GitHub in order to run the
included tests.
However, because those tests are timing dependent, they could
potentially fail even when the package itself was fine.
Because the tests were not useful, we switched back over to getting the
package from PyPI and only using pythonImportsCheck.
---
 .../python-modules/takethetime/default.nix    | 27 ++++++-------------
 1 file changed, 8 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/takethetime/default.nix b/pkgs/development/python-modules/takethetime/default.nix
index e6f5dd93b29f..66a9373a6cde 100644
--- a/pkgs/development/python-modules/takethetime/default.nix
+++ b/pkgs/development/python-modules/takethetime/default.nix
@@ -1,37 +1,26 @@
 { lib
 , buildPythonPackage
-, fetchFromGitHub
+, fetchPypi
 , pythonOlder
-, pytestCheckHook
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "takethetime";
   version = "0.3.1";
 
-  # pypi distribution doesn't include tests, so build from source instead
-  src = fetchFromGitHub {
-    owner = "ErikBjare";
-    repo = "TakeTheTime";
-    rev = "b0042ac5b1cc9d3b70ef59167b094469ceb660dd";
-    sha256 = "sha256-DwsMnP6G3BzOnINttaSC6QKkIKK5qyhUz+lN1DSvkw0=";
+  src = fetchPypi {
+    pname = "TakeTheTime";
+    inherit version;
+    sha256 = "sha256-2+MEU6G1lqOPni4/qOGtxa8tv2RsoIN61cIFmhb+L/k=";
   };
 
   disabled = pythonOlder "3.6";
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pytestFlagsArray = [ "tests/tests.py" ];
+  # Tests are timing dependent and aren't included with PyPI distribution
+  doCheck = false;
 
   pythonImportsCheck = [ "takethetime" ];
 
-  # Latest release is v0.3.1 on pypi, but this version was not bumped in
-  # the setup.py, causing packages that depend on v0.3.1 to fail to build.
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "version='0.3'" "version='0.3.1'"
-  '';
-
   meta = with lib; {
     description = "Simple time taking library using context managers";
     homepage = "https://github.com/ErikBjare/TakeTheTime";
