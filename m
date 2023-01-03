From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] anyqt: init at 0.2.0
Date: Tue, 03 Jan 2023 22:00:28 +0000
Message-ID: <208939.patch.baaff07f2510@nixpkgs.nixlore.dev>
In-Reply-To: <208939@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939/commits/baaff07f251021bc33fa585254bad494f75b6e6f
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/anyqt/default.nix          | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/anyqt/default.nix

diff --git a/pkgs/development/python-modules/anyqt/default.nix b/pkgs/development/python-modules/anyqt/default.nix
new file mode 100644
index 000000000000..06fb0b6114ab
--- /dev/null
+++ b/pkgs/development/python-modules/anyqt/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, pyqt5
+}:
+
+buildPythonPackage rec {
+  pname = "anyqt";
+  version = "0.2.0";
+  format = "setuptools";
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "ales-erjavec";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-dL2EUAMzWKq/oN3rXiEC6emDJddmg4KclT5ONKA0jfk=";
+  };
+
+  doCheck = false;
+
+  checkInputs = [ pyqt5 ];
+
+  pythonImportsCheck = [ "AnyQt" ];
+
+  meta = with lib; {
+    description = "A PyQt/PySide compatibility layer";
+    homepage = "https://anyqt.readthedocs.io";
+    changelog = "https://github.com/ales-erjavec/anyqt/releases/tag/${version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ totoroot ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7e1a758e4d4c..a31d5d1a3876 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -500,6 +500,8 @@ self: super: with self; {
 
   anyio = callPackage ../development/python-modules/anyio { };
 
+  anyqt = callPackage ../development/python-modules/anyqt { };
+
   anytree = callPackage ../development/python-modules/anytree {
     inherit (pkgs) graphviz;
   };
