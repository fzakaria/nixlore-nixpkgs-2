From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] gitlint: move to git-and-tools
Date: Sun, 04 Dec 2022 12:53:13 +0000
Message-ID: <204472.patch.66bc6efdd1e6@nixpkgs.nixlore.dev>
In-Reply-To: <204472@nixpkgs.nixlore.dev>
References: <204472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204472/commits/66bc6efdd1e60fbbb3a89fb482d2d7fc23b9d2b6
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/gitlint/default.nix         | 50 +++++++++++++++++++
 pkgs/tools/misc/gitlint/default.nix           | 50 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 51 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/applications/version-management/git-and-tools/gitlint/default.nix
 delete mode 100644 pkgs/tools/misc/gitlint/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/gitlint/default.nix b/pkgs/applications/version-management/git-and-tools/gitlint/default.nix
new file mode 100644
index 000000000000..626739864c71
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/gitlint/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildPythonApplication
+, fetchFromGitHub
+, gitMinimal
+, python3
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "gitlint";
+  version = "0.18.0";
+
+  src = fetchFromGitHub {
+    owner = "jorisroovers";
+    repo = "gitlint";
+    rev = "v${version}";
+    sha256 = "sha256-MmXzrooN+C9MUaAz4+IEGkGJWHbgvPMSLHgssM0wyN8=";
+  };
+
+  # Upstream splitted the project into gitlint and gitlint-core to
+  # simplify the dependency handling
+  sourceRoot = "source/gitlint-core";
+
+  propagatedBuildInputs = with python3.pkgs; [
+    arrow
+    click
+    sh
+  ];
+
+  checkInputs = with python3.pkgs; [
+    gitMinimal
+    pytestCheckHook
+  ];
+
+  postPatch = ''
+    # We don't need gitlint-core
+    substituteInPlace setup.py \
+      --replace "'gitlint-core[trusted-deps]==' + version," ""
+  '';
+
+  pythonImportsCheck = [
+    "gitlint"
+  ];
+
+  meta = with lib; {
+    description = "Linting for your git commit messages";
+    homepage = "https://jorisroovers.com/gitlint/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ethancedwards8 fab ];
+  };
+}
diff --git a/pkgs/tools/misc/gitlint/default.nix b/pkgs/tools/misc/gitlint/default.nix
deleted file mode 100644
index 626739864c71..000000000000
--- a/pkgs/tools/misc/gitlint/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ lib
-, buildPythonApplication
-, fetchFromGitHub
-, gitMinimal
-, python3
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "gitlint";
-  version = "0.18.0";
-
-  src = fetchFromGitHub {
-    owner = "jorisroovers";
-    repo = "gitlint";
-    rev = "v${version}";
-    sha256 = "sha256-MmXzrooN+C9MUaAz4+IEGkGJWHbgvPMSLHgssM0wyN8=";
-  };
-
-  # Upstream splitted the project into gitlint and gitlint-core to
-  # simplify the dependency handling
-  sourceRoot = "source/gitlint-core";
-
-  propagatedBuildInputs = with python3.pkgs; [
-    arrow
-    click
-    sh
-  ];
-
-  checkInputs = with python3.pkgs; [
-    gitMinimal
-    pytestCheckHook
-  ];
-
-  postPatch = ''
-    # We don't need gitlint-core
-    substituteInPlace setup.py \
-      --replace "'gitlint-core[trusted-deps]==' + version," ""
-  '';
-
-  pythonImportsCheck = [
-    "gitlint"
-  ];
-
-  meta = with lib; {
-    description = "Linting for your git commit messages";
-    homepage = "https://jorisroovers.com/gitlint/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ethancedwards8 fab ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12752d2015a3..e793f37bfb31 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1823,7 +1823,7 @@ with pkgs;
 
   gitless = callPackage ../applications/version-management/git-and-tools/gitless { };
 
-  gitlint = python3Packages.callPackage ../tools/misc/gitlint { };
+  gitlint = python3Packages.callPackage ../applications/version-management/git-and-tools/gitlint { };
 
   gitls = callPackage ../tools/security/gitls { };
 
