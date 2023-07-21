From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/31] python310Packages.sphinxcontrib-excel-table: add missing dependencies
Date: Fri, 21 Jul 2023 07:34:26 +0000
Message-ID: <244625.patch.2a458273fbd4@nixpkgs.nixlore.dev>
In-Reply-To: <244625@nixpkgs.nixlore.dev>
References: <244625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244625/commits/2a458273fbd4e8daba1651499e616287d0fd8e34
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinxcontrib-excel-table/default.nix          | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-excel-table/default.nix b/pkgs/development/python-modules/sphinxcontrib-excel-table/default.nix
index e48b24c3644f..4a0596d44be3 100644
--- a/pkgs/development/python-modules/sphinxcontrib-excel-table/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-excel-table/default.nix
@@ -1,20 +1,28 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, sphinx
+, docutils
+, jinja2
 , openpyxl
+, sphinx
 }:
 
 buildPythonPackage rec {
   pname = "sphinxcontrib-excel-table";
   version = "1.0.8";
+  format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256:1q79byn3k3ribvwqafbpixwabjhymk46ns8ym0hxcn8vhf5nljzd";
+    hash = "sha256-7Utqi4MbWdYhqB5pa8isHsqleI93OYX5XjGPOaxf6eA=";
   };
 
-  propagatedBuildInputs = [ sphinx openpyxl ];
+  propagatedBuildInputs = [
+    docutils
+    jinja2
+    openpyxl
+    sphinx
+  ];
 
   pythonImportsCheck = [ "sphinxcontrib.excel_table" ];
 
