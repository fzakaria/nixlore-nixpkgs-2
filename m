From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.bc-detect-secrets: init at 1.4.8
Date: Fri, 13 Jan 2023 11:08:45 +0000
Message-ID: <210516.patch.7830952d3c0c@nixpkgs.nixlore.dev>
In-Reply-To: <210516@nixpkgs.nixlore.dev>
References: <210516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210516/commits/7830952d3c0ca5ccc137f7b071a1e1ef15589640
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bc-detect-secrets/default.nix             | 28 +++++++++++++++++++
 .../tools/analysis/checkov/default.nix        |  5 ++--
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 33 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/bc-detect-secrets/default.nix

diff --git a/pkgs/development/python-modules/bc-detect-secrets/default.nix b/pkgs/development/python-modules/bc-detect-secrets/default.nix
new file mode 100644
index 000000000000..8b8673063504
--- /dev/null
+++ b/pkgs/development/python-modules/bc-detect-secrets/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pyyaml
+, requests
+}:
+
+buildPythonPackage rec {
+  pname = "bc-detect-secrets";
+  version = "1.4.8";
+
+  propagatedBuildInputs = [
+    pyyaml
+    requests
+  ];
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-T26g5Om6X0SeTJeVblhtWO0/iI3YnTUg4kZPDZIaLJ4=";
+  };
+
+  meta = with lib; {
+    description = "Tool for detecting secrets in the codebase";
+    homepage = "https://github.com/bridgecrewio/detect-secrets";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
index 2db9533590a3..7a0b4707b7e7 100644
--- a/pkgs/development/tools/analysis/checkov/default.nix
+++ b/pkgs/development/tools/analysis/checkov/default.nix
@@ -32,14 +32,14 @@ with py.pkgs;
 
 buildPythonApplication rec {
   pname = "checkov";
-  version = "2.1.20";
+  version = "2.2.258";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = pname;
     rev = version;
-    hash = "sha256-dXpgm9S++jtBhuzX9db8Pm5LF6Qb4isXx5uyOGdWGUc=";
+    hash = "sha256-yggai2U6PFqct9s26qU53UK0Vxl9ZJD9FW4VTbSZd6I=";
   };
 
   patches = [
@@ -56,6 +56,7 @@ buildPythonApplication rec {
     aiohttp
     aiomultiprocess
     argcomplete
+    bc-detect-secrets
     bc-python-hcl2
     boto3
     cachetools
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4deea32d2aa9..dc06960849da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1173,6 +1173,8 @@ self: super: with self; {
 
   bbox = callPackage ../development/python-modules/bbox { };
 
+  bc-detect-secrets = callPackage ../development/python-modules/bc-detect-secrets { };
+
   bc-python-hcl2 = callPackage ../development/python-modules/bc-python-hcl2 { };
 
   bcdoc = callPackage ../development/python-modules/bcdoc { };
