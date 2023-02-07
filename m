From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.interface-meta: init at 1.3.0
Date: Tue, 07 Feb 2023 16:39:02 +0000
Message-ID: <215155.patch.f1c10cbffbd2@nixpkgs.nixlore.dev>
In-Reply-To: <215155@nixpkgs.nixlore.dev>
References: <215155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215155/commits/f1c10cbffbd2ceaeb5b23f7e03119a61ad58c5cb
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/interface-meta/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/interface-meta/default.nix

diff --git a/pkgs/development/python-modules/interface-meta/default.nix b/pkgs/development/python-modules/interface-meta/default.nix
new file mode 100644
index 000000000000..c6758bf17209
--- /dev/null
+++ b/pkgs/development/python-modules/interface-meta/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, poetry-core
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "interface-meta";
+  version = "1.3.0";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "matthewwardrop";
+    repo = "interface_meta";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-DSL1cS0sz1epIZaLsISwnVnkrBdshzRCWGMsZXkI8Gc=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml  \
+      --replace 'version = "0.0.0"' 'version = "${version}"'
+  '';
+
+  nativeBuildInputs = [ poetry-core ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [
+    "interface_meta"
+  ];
+
+  meta = with lib; {
+    description = "Convenient way to expose an extensible API with enforced method signatures and convenient documentation";
+    homepage = "https://github.com/matthewwardrop/interface_meta";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c025140f5393..80aae16972c1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4690,6 +4690,8 @@ self: super: with self; {
 
   intellifire4py = callPackage ../development/python-modules/intellifire4py { };
 
+  interface-meta = callPackage ../development/python-modules/interface-meta { };
+
   intensity-normalization = callPackage ../development/python-modules/intensity-normalization { };
 
   internetarchive = callPackage ../development/python-modules/internetarchive { };
