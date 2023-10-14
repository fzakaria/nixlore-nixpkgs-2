From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/32] dynamicprompts
Date: Sat, 14 Oct 2023 00:13:49 +0000
Message-ID: <260968.patch.c235b026c088@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/c235b026c08825cb5056c6f7150deaa1811b9a8d
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dynamicprompts/default.nix | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/dynamicprompts/default.nix

diff --git a/pkgs/development/python-modules/dynamicprompts/default.nix b/pkgs/development/python-modules/dynamicprompts/default.nix
new file mode 100644
index 000000000000..2ba170a78a05
--- /dev/null
+++ b/pkgs/development/python-modules/dynamicprompts/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, hatchling
+, jinja2
+, pyparsing
+, pytest
+, pytest-cov
+, pytest-lazy-fixture
+, requests
+, transformers
+}:
+
+buildPythonPackage rec {
+  pname = "dynamicprompts";
+  version = "0.27.1";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-lS/UgfZoR4wWozdtSAFBenIRljuPxnL8fMQT3dIA7WE=";
+  };
+
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  propagatedBuildInputs = [
+    jinja2
+    pyparsing
+  ];
+
+  passthru.optional-dependencies = {
+    dev = [
+      pytest
+      pytest-cov
+      pytest-lazy-fixture
+    ];
+    feelinglucky = [
+      requests
+    ];
+    magicprompt = [
+      transformers
+    ];
+  };
+
+  pythonImportsCheck = [ "dynamicprompts" ];
+
+  meta = with lib; {
+    description = "Dynamic prompts templating library for Stable Diffusion";
+    homepage = "https://pypi.org/project/dynamicprompts/";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 360887a9357e..f4cfe43c033d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3428,6 +3428,8 @@ self: super: with self; {
 
   dynalite-devices = callPackage ../development/python-modules/dynalite-devices { };
 
+  dynamicprompts = callPackage ../development/python-modules/dynamicprompts { };
+
   dynd = callPackage ../development/python-modules/dynd { };
 
   eagle100 = callPackage ../development/python-modules/eagle100 { };
