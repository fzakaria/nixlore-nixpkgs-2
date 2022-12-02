From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] git-aggregator: move to git-and-tools
Date: Fri, 02 Dec 2022 02:32:12 +0000
Message-ID: <204038.patch.a7764c1146a6@nixpkgs.nixlore.dev>
In-Reply-To: <204038@nixpkgs.nixlore.dev>
References: <204038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204038/commits/a7764c1146a6624409e0bd3e175ef27e2a42157b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git-aggregator/default.nix  | 43 +++++++++++++++++++
 .../tools/git-aggregator/default.nix          | 43 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 44 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/applications/version-management/git-and-tools/git-aggregator/default.nix
 delete mode 100644 pkgs/development/tools/git-aggregator/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/git-aggregator/default.nix b/pkgs/applications/version-management/git-and-tools/git-aggregator/default.nix
new file mode 100644
index 000000000000..9b2465366f67
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/git-aggregator/default.nix
@@ -0,0 +1,43 @@
+{ lib, git, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "git-aggregator";
+  version = "2.1.0";
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-79xNPzYP1j71sU5wZM5e2xTqQExqQEdxXPxbk4T/Scw=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    argcomplete
+    colorama
+    git
+    kaptan
+    requests
+  ];
+
+  checkInputs = [
+    git
+  ];
+
+  preCheck = ''
+    export HOME="$(mktemp -d)"
+    git config --global user.name John
+    git config --global user.email john@localhost
+    git config --global init.defaultBranch master
+    git config --global pull.rebase false
+  '';
+
+  meta = with lib; {
+    description = "Manage the aggregation of git branches from different remotes to build a consolidated one";
+    homepage = "https://github.com/acsone/git-aggregator";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ lourkeur ];
+    mainProgram = "gitaggregate";
+  };
+}
diff --git a/pkgs/development/tools/git-aggregator/default.nix b/pkgs/development/tools/git-aggregator/default.nix
deleted file mode 100644
index 9b2465366f67..000000000000
--- a/pkgs/development/tools/git-aggregator/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib, git, python3Packages }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "git-aggregator";
-  version = "2.1.0";
-
-  src = python3Packages.fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-79xNPzYP1j71sU5wZM5e2xTqQExqQEdxXPxbk4T/Scw=";
-  };
-
-  nativeBuildInputs = with python3Packages; [
-    setuptools-scm
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    argcomplete
-    colorama
-    git
-    kaptan
-    requests
-  ];
-
-  checkInputs = [
-    git
-  ];
-
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-    git config --global user.name John
-    git config --global user.email john@localhost
-    git config --global init.defaultBranch master
-    git config --global pull.rebase false
-  '';
-
-  meta = with lib; {
-    description = "Manage the aggregation of git branches from different remotes to build a consolidated one";
-    homepage = "https://github.com/acsone/git-aggregator";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ lourkeur ];
-    mainProgram = "gitaggregate";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e437a6382747..15f5df047c9e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1619,7 +1619,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  git-aggregator = callPackage ../development/tools/git-aggregator { };
+  git-aggregator = callPackage ../applications/version-management/git-and-tools/git-aggregator { };
 
   git-annex-metadata-gui = libsForQt5.callPackage ../applications/version-management/git-and-tools/git-annex-metadata-gui {
     inherit (python3Packages) buildPythonApplication pyqt5 git-annex-adapter;
