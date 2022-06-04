From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lexicon: 3.9.4 -> 3.11.2
Date: Sat, 04 Jun 2022 20:16:06 +0000
Message-ID: <176287.patch.6f51712b1718@nixpkgs.nixlore.dev>
In-Reply-To: <176287@nixpkgs.nixlore.dev>
References: <176287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176287/commits/6f51712b1718c047cd9dff396b6cb2298eac13aa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AnalogJ/lexicon/blob/v3.11.2/CHANGELOG.md
---
 pkgs/tools/admin/lexicon/default.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/admin/lexicon/default.nix b/pkgs/tools/admin/lexicon/default.nix
index c060f600d324..db832b20dc69 100644
--- a/pkgs/tools/admin/lexicon/default.nix
+++ b/pkgs/tools/admin/lexicon/default.nix
@@ -7,16 +7,21 @@ with python3.pkgs;
 
 buildPythonApplication rec {
   pname = "lexicon";
-  version = "3.9.4";
+  version = "3.11.2";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "AnalogJ";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-TySgIxBEl2RolndAkEN4vCIDKaI48vrh2ocd+CTn7Ow=";
+    hash = "sha256-z0GaA1O0ctP280QvhdzW7Cxonidz9dOnP6N4RJ+tqfw=";
   };
 
+  postPatch = ''
+    substituteInPlace lexicon/tests/providers/test_oci.py \
+      --replace "os.remove(KEY_FILE)" 'os.system(f"rm -f {KEY_FILE}")'
+  '';
+
   nativeBuildInputs = [
     poetry-core
   ];
@@ -26,16 +31,13 @@ buildPythonApplication rec {
     boto3
     cryptography
     dnspython
-    future
+    importlib-metadata
     localzone
     oci
-    pynamecheap
     pyyaml
     requests
     softlayer
     tldextract
-    transip
-    xmltodict
     zeep
   ];
 
@@ -46,9 +48,15 @@ buildPythonApplication rec {
     vcrpy
   ];
 
+  preCheck = ''
+    export HOME=$TEMP
+  '';
+
   disabledTestPaths = [
     # Tests require network access
     "lexicon/tests/providers/test_auto.py"
+    # some problem with VCR.py
+    "lexicon/tests/providers/test_namecheap.py"
   ];
 
   pythonImportsCheck = [
