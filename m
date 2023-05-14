From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.rich-argparse: init at 1.1.0
Date: Sun, 14 May 2023 22:23:55 +0000
Message-ID: <231944.patch.90ab128e3f27@nixpkgs.nixlore.dev>
In-Reply-To: <231944@nixpkgs.nixlore.dev>
References: <231944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231944/commits/90ab128e3f2747a0f1a07471b967e511fd1481b7
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rich-argparse/default.nix  | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/rich-argparse/default.nix

diff --git a/pkgs/development/python-modules/rich-argparse/default.nix b/pkgs/development/python-modules/rich-argparse/default.nix
new file mode 100644
index 000000000000..5578acbe5b69
--- /dev/null
+++ b/pkgs/development/python-modules/rich-argparse/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, hatchling
+, rich
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "rich-argparse";
+  version = "1.1.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "hamdanal";
+    repo = "rich-argparse";
+    rev = "v${version}";
+    hash = "sha256-Rnv4A9pZ5VHpNjrWnsKyxQ4ISCLjIUu3tbbOzP4uFuw=";
+  };
+
+  propagatedBuildInputs = [
+    hatchling
+    rich
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "rich_argparse"
+  ];
+
+  meta = with lib; {
+    description = "Format argparse help output using rich.";
+    homepage = "https://github.com/hamdanal/rich-argparse";
+    changelog = "https://github.com/hamdanal/rich-argparse/blob/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ graham33 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9b4fa24e4135..cb0c94549784 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10492,6 +10492,8 @@ self: super: with self; {
 
   rich = callPackage ../development/python-modules/rich { };
 
+  rich-argparse = callPackage ../development/python-modules/rich-argparse { };
+
   rich-argparse-plus = callPackage ../development/python-modules/rich-argparse-plus { };
 
   rich-click = callPackage ../development/python-modules/rich-click { };
