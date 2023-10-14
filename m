From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/32] flexgen
Date: Sat, 14 Oct 2023 00:13:53 +0000
Message-ID: <260968.patch.9cab4d916f06@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/9cab4d916f06aa43483c99aa498f6ea323948118
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flexgen/default.nix        | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/flexgen/default.nix

diff --git a/pkgs/development/python-modules/flexgen/default.nix b/pkgs/development/python-modules/flexgen/default.nix
new file mode 100644
index 000000000000..f7918fda1e34
--- /dev/null
+++ b/pkgs/development/python-modules/flexgen/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, attrs
+, numpy
+, pulp
+, torch
+, tqdm
+, transformers
+}:
+
+buildPythonPackage rec {
+  pname = "flexgen";
+  version = "0.1.7";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-GYnl5CYsMWgTdbCfhWcNyjtpnHCXAcYWtMUmAJcRQAM=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    attrs
+    numpy
+    pulp
+    torch
+    tqdm
+    transformers
+  ];
+
+  pythonImportsCheck = [ "flexgen" ];
+
+  meta = with lib; {
+    description = "Running large language models like OPT-175B/GPT-3 on a single GPU. Focusing on high-throughput large-batch generation";
+    homepage = "https://github.com/FMInference/FlexGen";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jpetrucciani ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb586622acd6..d2056cc0aa68 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4129,6 +4129,8 @@ self: super: with self; {
 
   flet-core = callPackage ../development/python-modules/flet-core { };
 
+  flexgen = callPackage ../development/python-modules/flexgen { };
+
   flexmock = callPackage ../development/python-modules/flexmock { };
 
   flickrapi = callPackage ../development/python-modules/flickrapi { };
