From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python310Packages.auto-gpt-plugin-template: init at 0.0.3
Date: Sat, 06 May 2023 17:22:35 +0000
Message-ID: <230370.patch.3661991ef8af@nixpkgs.nixlore.dev>
In-Reply-To: <230370@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370/commits/3661991ef8af4232c070417e7398721a3251e6ff
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../auto-gpt-plugin-template/default.nix      | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/auto-gpt-plugin-template/default.nix

diff --git a/pkgs/development/python-modules/auto-gpt-plugin-template/default.nix b/pkgs/development/python-modules/auto-gpt-plugin-template/default.nix
new file mode 100644
index 000000000000..d9963355601f
--- /dev/null
+++ b/pkgs/development/python-modules/auto-gpt-plugin-template/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  abstract-singleton,
+  hatchling,
+}:
+
+buildPythonPackage rec {
+  pname = "auto-gpt-plugin-template";
+  version = "0.0.3";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "auto_gpt_plugin_template";
+    hash = "sha256-P1ERD3jbSQqJpRQvzfRBdu8IgSWkGPUHsQDoE+pa/QY=";
+  };
+
+  nativeBuildInputs = [
+    abstract-singleton
+  ];
+
+  propagatedBuildInputs = [
+    hatchling
+  ];
+
+  meta = {
+    changelog = "https://github.com/Significant-Gravitas/Auto-GPT-Plugin-Template/releases/tag/${version}";
+    homepage = "https://github.com/Significant-Gravitas/Auto-GPT-Plugin-Template";
+    description = "A starting point for developing your own plug-in for Auto-GPT";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 355fafccdde2..a7e9db3fe10b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -814,6 +814,8 @@ self: super: with self; {
 
   authres = callPackage ../development/python-modules/authres { };
 
+  auto-gpt-plugin-template = callPackage ../development/python-modules/auto-gpt-plugin-template { };
+
   autobahn = callPackage ../development/python-modules/autobahn { };
 
   autocommand = callPackage ../development/python-modules/autocommand { };
