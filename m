From: "michaelBelsanti" <quasigod-io@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3.pkgs.inputs: init at 0.5
Date: Mon, 15 May 2023 17:01:07 +0000
Message-ID: <232065.patch.62701987a613@nixpkgs.nixlore.dev>
In-Reply-To: <232065@nixpkgs.nixlore.dev>
References: <232065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232065/commits/62701987a613e085643db394eaa63654d39c2997
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inputs/default.nix         | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/inputs/default.nix

diff --git a/pkgs/development/python-modules/inputs/default.nix b/pkgs/development/python-modules/inputs/default.nix
new file mode 100644
index 000000000000..53421b0b9614
--- /dev/null
+++ b/pkgs/development/python-modules/inputs/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+}:
+
+buildPythonPackage rec {
+  pname = "inputs";
+  version = "0.5";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "zeth";
+    repo = "inputs";
+    rev = "v${version}";
+    hash = "sha256-tU1R6lhSMZj3Y6XdrT/Yfbte/BdLDvo6TzvLbnr+1vo=";
+  };
+
+  pythonImportsCheck = [ "inputs" ];
+
+  meta = with lib; {
+    description = "Cross-platform Python support for keyboards, mice and gamepads";
+    homepage = "https://github.com/zeth/inputs";
+    changelog = "https://github.com/zeth/inputs/blob/${src.rev}/CHANGELOG.rst";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 771e8cf60c57..d026b1180c58 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5270,6 +5270,8 @@ self: super: with self; {
 
   inotifyrecursive = callPackage ../development/python-modules/inotifyrecursive { };
 
+  inputs = callPackage ../development/python-modules/inputs { };
+
   inquirer = callPackage ../development/python-modules/inquirer { };
 
   inquirerpy = callPackage ../development/python-modules/inquirerpy { };
