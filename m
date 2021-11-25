From: "Sebastian Neubauer" <Sebastian.Neubauer@amd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yamlpath: init at 3.6.3
Date: Thu, 25 Nov 2021 16:18:17 +0000
Message-ID: <147378.patch.304f58d0926d@nixpkgs.nixlore.dev>
In-Reply-To: <147378@nixpkgs.nixlore.dev>
References: <147378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147378/commits/304f58d0926d302b543be92d37108a1e50d14b9f
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yamlpath/default.nix | 48 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/tools/yamlpath/default.nix

diff --git a/pkgs/development/tools/yamlpath/default.nix b/pkgs/development/tools/yamlpath/default.nix
new file mode 100644
index 000000000000..b769c33d2317
--- /dev/null
+++ b/pkgs/development/tools/yamlpath/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, python3Packages
+, fetchFromGitHub
+, hiera-eyaml
+, python3
+}:
+let
+  py = python3.override {
+    packageOverrides = self: super: {
+      ruamel-yaml = super.ruamel-yaml.overridePythonAttrs(old: rec {
+        pname = "ruamel.yaml";
+        version = "0.17.10";
+        src = python3Packages.fetchPypi {
+          inherit pname version;
+          sha256 = "EGvI1txqD/fJGWpHVwQyA29B1Va3eca05hgIX1fjnmc=";
+        };
+      });
+    };
+  };
+in
+py.pkgs.buildPythonPackage rec {
+  pname = "yamlpath";
+  version = "3.6.3";
+
+  src = fetchFromGitHub {
+    owner = "wwkimball";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "4lLKMMsjVWbnfiaOzdBePOtOwPN8nui3Ux6e55YdGoo=";
+  };
+
+  propagatedBuildInputs = with py.pkgs; [ ruamel-yaml ];
+  checkInputs = with py.pkgs; [ hiera-eyaml mock pytest-console-scripts pytestCheckHook ];
+
+  preCheck = ''
+    export PATH=$PATH:$out/bin
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/wwkimball/yamlpath";
+    description = "Command-line processors for YAML/JSON/Compatible data";
+    longDescription = ''
+      Command-line get/set/merge/validate/scan/convert/diff processors for YAML/JSON/Compatible data using powerful, intuitive, command-line friendly syntax
+     '';
+    license = licenses.isc;
+    maintainers = with maintainers; [ Flakebi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f32d5264aebb..8547208a22e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11980,6 +11980,8 @@ with pkgs;
 
   yamllint = with python3Packages; toPythonApplication yamllint;
 
+  yamlpath = callPackage ../development/tools/yamlpath { };
+
   yaml-merge = callPackage ../tools/text/yaml-merge { };
 
   yeshup = callPackage ../tools/system/yeshup { };
