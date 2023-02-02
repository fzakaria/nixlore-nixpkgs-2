From: "Matt Melling" <mattmelling@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.clldutils: 3.9.0 -> 3.19.0
Date: Thu, 02 Feb 2023 18:02:31 +0000
Message-ID: <214225.patch.10a5141ef50b@nixpkgs.nixlore.dev>
In-Reply-To: <214225@nixpkgs.nixlore.dev>
References: <214225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214225/commits/10a5141ef50b32a156008c36c916ab88d18c1549
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tidy up, add missing deps for new version, add self as maintainer. Fixes build
for python311Packages.segments.
---
 .../python-modules/clldutils/default.nix      | 36 ++++++++++++-------
 1 file changed, 23 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/clldutils/default.nix b/pkgs/development/python-modules/clldutils/default.nix
index cbd1e4615c11..1de1b81d89b6 100644
--- a/pkgs/development/python-modules/clldutils/default.nix
+++ b/pkgs/development/python-modules/clldutils/default.nix
@@ -1,28 +1,33 @@
 { lib
-, buildPythonPackage
-, fetchFromGitHub
-, isPy27
 , attrs
+, buildPythonPackage
 , colorlog
 , csvw
-, python-dateutil
-, tabulate
+, fetchFromGitHub
+, git
+, isPy27
+, lxml
+, markdown
+, markupsafe
 , mock
 , postgresql
-, pytestCheckHook
+, pylatexenc
 , pytest-mock
+, pytestCheckHook
+, python-dateutil
+, tabulate
 }:
 
 buildPythonPackage rec {
   pname = "clldutils";
-  version = "3.9.0";
+  version = "3.19.0";
   disabled = isPy27;
 
   src = fetchFromGitHub {
     owner = "clld";
     repo = pname;
     rev = "v${version}";
-    sha256 = "07ljq7v1zvaxyl6xn4a2p4097lgd5j9bz71lf05y5bz8k024mxbr";
+    sha256 = "sha256-dva0lbbTxvETDPkACxpI3PPzWh5gz87Fv6W3lTjNv3Q=";
   };
 
   patchPhase = ''
@@ -30,18 +35,23 @@ buildPythonPackage rec {
   '';
 
   propagatedBuildInputs = [
-    python-dateutil
-    tabulate
-    colorlog
     attrs
+    colorlog
     csvw
+    lxml
+    markdown
+    markupsafe
+    pylatexenc
+    python-dateutil
+    tabulate
   ];
 
   nativeCheckInputs = [
     mock
     postgresql
-    pytestCheckHook
     pytest-mock
+    pytestCheckHook
+    git
   ];
 
   disabledTests = [
@@ -54,6 +64,6 @@ buildPythonPackage rec {
     description = "Utilities for clld apps without the overhead of requiring pyramid, rdflib et al";
     homepage = "https://github.com/clld/clldutils";
     license = licenses.asl20;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ melling ];
   };
 }
