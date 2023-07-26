From: "urlordjames" <32751441+urlordjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.svgelements: init at 1.9.5
Date: Wed, 26 Jul 2023 17:26:53 +0000
Message-ID: <245569.patch.f30b8f108ffc@nixpkgs.nixlore.dev>
In-Reply-To: <245569@nixpkgs.nixlore.dev>
References: <245569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245569/commits/f30b8f108ffc93a92b05f94808fbf0bf89d3e52b
X-GitHub-Login: urlordjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/svgelements/default.nix    | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/svgelements/default.nix

diff --git a/pkgs/development/python-modules/svgelements/default.nix b/pkgs/development/python-modules/svgelements/default.nix
new file mode 100644
index 000000000000..ae304910f15c
--- /dev/null
+++ b/pkgs/development/python-modules/svgelements/default.nix
@@ -0,0 +1,26 @@
+{ buildPythonPackage, fetchPypi, pythonPackages, lib }:
+
+buildPythonPackage rec {
+  pname = "svgelements";
+  version = "1.9.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-4ZJkirfgemejVc4Zt/HYoUl9Yv7Kbevj3b2S2GF+874=";
+  };
+
+  checkInputs = with pythonPackages; [
+    unittestCheckHook
+    numpy
+    scipy
+    pillow
+  ];
+  pythonImportsCheck = [ "svgelements" ];
+
+  meta = with lib; {
+    description = "High fidelity SVG parsing and geometric rendering";
+    homepage = "https://github.com/meerk40t/svgelements";
+    license = licenses.mit;
+    maintainers = with maintainers; [ urlordjames ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e643cf5861c9..06606c89fe91 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12226,6 +12226,8 @@ self: super: with self; {
 
   svg2tikz = callPackage ../development/python-modules/svg2tikz { };
 
+  svgelements = callPackage ../development/python-modules/svgelements { };
+
   svglib = callPackage ../development/python-modules/svglib { };
 
   svg-path = callPackage ../development/python-modules/svg-path { };
