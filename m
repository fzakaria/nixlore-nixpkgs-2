From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pyatome: disable on older Python releases
Date: Thu, 22 Sep 2022 22:27:06 +0000
Message-ID: <192495.patch.cea111161b02@nixpkgs.nixlore.dev>
In-Reply-To: <192495@nixpkgs.nixlore.dev>
References: <192495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192495/commits/cea111161b02f1a823698038bfd01bc93607e391
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pyatome/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyatome/default.nix b/pkgs/development/python-modules/pyatome/default.nix
index 6d6b949a1c0e..efc0a8ba554b 100644
--- a/pkgs/development/python-modules/pyatome/default.nix
+++ b/pkgs/development/python-modules/pyatome/default.nix
@@ -4,21 +4,29 @@
 , requests
 , simplejson
 , fake-useragent
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pyatome";
   version = "0.1.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     pname = "pyAtome";
     inherit version;
-    sha256 = "sha256-DGkgW6emh/esZa/alUjBbpLXlU4EVIPkysn9a0LgcJ4=";
+    hash = "sha256-DGkgW6emh/esZa/alUjBbpLXlU4EVIPkysn9a0LgcJ4=";
   };
 
-  propagatedBuildInputs = [ requests simplejson fake-useragent ];
+  propagatedBuildInputs = [
+    requests
+    simplejson
+    fake-useragent
+  ];
 
-  # no tests  in PyPI tarballs
+  # No tests in PyPI tarballs
   doCheck = false;
 
   pythonImportsCheck = [
