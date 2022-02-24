From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] python3Packages.padaos: init at 0.1.10
Date: Thu, 24 Feb 2022 00:29:30 +0000
Message-ID: <161596.patch.e56bfaf01f87@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596/commits/e56bfaf01f87758614ba198cc6f1f5d3bf0ef2b1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/padaos/default.nix         | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/padaos/default.nix

diff --git a/pkgs/development/python-modules/padaos/default.nix b/pkgs/development/python-modules/padaos/default.nix
new file mode 100644
index 000000000000..bd8d9db74647
--- /dev/null
+++ b/pkgs/development/python-modules/padaos/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+}:
+
+let
+  pname = "padaos";
+  version = "0.1.10";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "MycroftAI";
+    repo = "padaos";
+    rev = "v${version}";
+    hash = "sha256-fzKewg0olo15b8ce/FMM/0acotSzIYePVq3Arh1lDxM=";
+  };
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "A rigid, lightweight, dead-simple intent parser";
+    homepage = "https://github.com/MycroftAI/padaos";
+    license = licenses.mit;
+    maintainers = teams.mycroft.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd8cb92c4993..af2ff63bec8d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5967,6 +5967,8 @@ in {
 
   packet-python = callPackage ../development/python-modules/packet-python { };
 
+  padaos = callPackage ../development/python-modules/padaos { };
+
   pafy = callPackage ../development/python-modules/pafy { };
 
   pagelabels = callPackage ../development/python-modules/pagelabels { };
