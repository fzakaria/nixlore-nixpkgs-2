From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/32] diffusers
Date: Sat, 14 Oct 2023 00:13:34 +0000
Message-ID: <260968.patch.6ff2a65e1df1@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/6ff2a65e1df1db65f7fe1c54b02e15f35d72287e
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/diffusers/default.nix      | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/diffusers/default.nix

diff --git a/pkgs/development/python-modules/diffusers/default.nix b/pkgs/development/python-modules/diffusers/default.nix
new file mode 100644
index 000000000000..32d8fe54d223
--- /dev/null
+++ b/pkgs/development/python-modules/diffusers/default.nix
@@ -0,0 +1,43 @@
+{ buildPythonPackage
+, fetchPypi
+, setuptools
+, safetensors
+, isPy27
+, numpy
+, pillow
+, requests
+, regex
+, importlib-metadata
+, huggingface-hub
+}:
+
+buildPythonPackage rec {
+  pname = "diffusers";
+  version = "0.21.4";
+
+  disabled = isPy27;
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-P6w4gzF5Qn8WfGdd2nHue09eYnIARXqNUn5Aza+XJog=";
+  };
+
+  propagatedBuildInputs = [
+    safetensors
+    setuptools
+    pillow
+    numpy
+    requests
+    regex
+    importlib-metadata
+    huggingface-hub
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Diffusers";
+    homepage = "https://github.com/huggingface/diffusers";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c60f88604c13..59e33f09d5ab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2808,6 +2808,8 @@ self: super: with self; {
 
   diffsync = callPackage ../development/python-modules/diffsync { };
 
+  diffusers = callPackage ../development/python-modules/diffusers { };
+
   digital-ocean = callPackage ../development/python-modules/digitalocean { };
 
   digi-xbee = callPackage ../development/python-modules/digi-xbee { };
