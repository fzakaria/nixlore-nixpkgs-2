From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yamlpath: 3.6.3 -> 3.6.7
Date: Sun, 09 Oct 2022 17:08:36 +0000
Message-ID: <195258.patch.b60d756a713d@nixpkgs.nixlore.dev>
In-Reply-To: <195258@nixpkgs.nixlore.dev>
References: <195258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195258/commits/b60d756a713d80673b2a6f4716e94d040bb59870
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yamlpath/default.nix | 45 +++++++++++----------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/tools/yamlpath/default.nix b/pkgs/development/tools/yamlpath/default.nix
index b769c33d2317..1197f7ce5c3e 100644
--- a/pkgs/development/tools/yamlpath/default.nix
+++ b/pkgs/development/tools/yamlpath/default.nix
@@ -1,46 +1,47 @@
 { lib
-, python3Packages
 , fetchFromGitHub
 , hiera-eyaml
 , python3
 }:
-let
-  py = python3.override {
-    packageOverrides = self: super: {
-      ruamel-yaml = super.ruamel-yaml.overridePythonAttrs(old: rec {
-        pname = "ruamel.yaml";
-        version = "0.17.10";
-        src = python3Packages.fetchPypi {
-          inherit pname version;
-          sha256 = "EGvI1txqD/fJGWpHVwQyA29B1Va3eca05hgIX1fjnmc=";
-        };
-      });
-    };
-  };
-in
-py.pkgs.buildPythonPackage rec {
+
+python3.pkgs.buildPythonApplication rec {
   pname = "yamlpath";
-  version = "3.6.3";
+  version = "3.6.7";
+  format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "wwkimball";
     repo = pname;
     rev = "v${version}";
-    sha256 = "4lLKMMsjVWbnfiaOzdBePOtOwPN8nui3Ux6e55YdGoo=";
+    sha256 = "sha256-lz8n3c+NohZnkbAoF/9rHsGzXW5PWPOsJKUFqqenIRg=";
   };
 
-  propagatedBuildInputs = with py.pkgs; [ ruamel-yaml ];
-  checkInputs = with py.pkgs; [ hiera-eyaml mock pytest-console-scripts pytestCheckHook ];
+  propagatedBuildInputs = with python3.pkgs; [
+    python-dateutil
+    ruamel-yaml
+  ];
+
+  checkInputs = with python3.pkgs; [
+    hiera-eyaml
+    mock
+    pytest-console-scripts
+    pytestCheckHook
+  ];
 
   preCheck = ''
     export PATH=$PATH:$out/bin
   '';
 
+  pythonImportsCheck = [
+    "yamlpath"
+  ];
+
   meta = with lib; {
-    homepage = "https://github.com/wwkimball/yamlpath";
     description = "Command-line processors for YAML/JSON/Compatible data";
+    homepage = "https://github.com/wwkimball/yamlpath";
     longDescription = ''
-      Command-line get/set/merge/validate/scan/convert/diff processors for YAML/JSON/Compatible data using powerful, intuitive, command-line friendly syntax
+      Command-line get/set/merge/validate/scan/convert/diff processors for YAML/JSON/Compatible data
+      using powerful, intuitive, command-line friendly syntax
      '';
     license = licenses.isc;
     maintainers = with maintainers; [ Flakebi ];
