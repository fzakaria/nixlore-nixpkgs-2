From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Package.mergedb: add some blank lines
Date: Mon, 04 Apr 2022 21:04:31 +0000
Message-ID: <167236.patch.16e14a8acb6f@nixpkgs.nixlore.dev>
In-Reply-To: <167236@nixpkgs.nixlore.dev>
References: <167236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167236/commits/16e14a8acb6f9ea4fabdeb0fa9b1c7cda3adf5c0
X-GitHub-Login: graysonhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mergedb/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mergedb/default.nix b/pkgs/development/python-modules/mergedb/default.nix
index 91216f240fa1..db8e8f0c088c 100644
--- a/pkgs/development/python-modules/mergedb/default.nix
+++ b/pkgs/development/python-modules/mergedb/default.nix
@@ -12,8 +12,10 @@
 buildPythonPackage rec {
   pname = "mergedb";
   version = "0.1.1";
+  format = "setuptools";
 
   disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "2034c18dca23456c5b166b63d94300bcd8ec9f386e6cd639c2f66e141c0313f9";
@@ -22,22 +24,26 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     setuptools-scm
   ];
+
   propagatedBuildInputs = [
     pyyaml
     colorama
     jinja2
   ];
+
   checkInputs = [
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [ "mergedb" ];
+  pythonImportsCheck = [
+    "mergedb"
+  ];
 
   meta = with lib; {
     description = "A tool/library for deep merging YAML files";
     homepage = "https://github.com/graysonhead/mergedb";
     license = licenses.gpl3Only;
-    maintainers = [ maintainers.graysonhead ];
+    maintainers = with maintainers; [ graysonhead ];
   };
 }
 
