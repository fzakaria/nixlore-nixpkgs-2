From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/32] compel
Date: Sat, 14 Oct 2023 00:13:33 +0000
Message-ID: <260968.patch.505be04ac966@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/505be04ac966113818c45436dd14136a03632ea6
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/compel/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/compel/default.nix

diff --git a/pkgs/development/python-modules/compel/default.nix b/pkgs/development/python-modules/compel/default.nix
new file mode 100644
index 000000000000..82c8906f39c0
--- /dev/null
+++ b/pkgs/development/python-modules/compel/default.nix
@@ -0,0 +1,35 @@
+{ buildPythonPackage
+, fetchPypi
+, setuptools
+, transformers
+, diffusers
+, pyparsing
+, torch
+}:
+
+buildPythonPackage rec {
+  pname = "compel";
+  version = "2.0.2";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-Lp3mS26l+d9Z+Prn662aV9HzadzJU8hkWICkm7GcLHw=";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+    diffusers
+    pyparsing
+    transformers
+    torch
+  ];
+
+  # TODO FIXME
+  doCheck = false;
+
+  meta = {
+    description = "A prompting enhancement library for transformers-type text embedding systems";
+    homepage = "https://github.com/damian0815/compel";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b75c47bc275..c60f88604c13 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2254,6 +2254,8 @@ self: super: with self; {
 
   commonmark = callPackage ../development/python-modules/commonmark { };
 
+  compel = callPackage ../development/python-modules/compel { };
+
   compiledb = callPackage ../development/python-modules/compiledb { };
 
   complycube = callPackage ../development/python-modules/complycube { };
