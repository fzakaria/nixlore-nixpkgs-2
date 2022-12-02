From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] gitless: move to git-and-tools
Date: Fri, 02 Dec 2022 02:32:28 +0000
Message-ID: <204038.patch.7389c44bcdc3@nixpkgs.nixlore.dev>
In-Reply-To: <204038@nixpkgs.nixlore.dev>
References: <204038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204038/commits/7389c44bcdc3bb02088dc0460351bd3ca96526ca
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/gitless/default.nix         | 41 +++++++++++++++++++
 .../version-management/gitless/default.nix    | 41 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 42 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/applications/version-management/git-and-tools/gitless/default.nix
 delete mode 100644 pkgs/applications/version-management/gitless/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/gitless/default.nix b/pkgs/applications/version-management/git-and-tools/gitless/default.nix
new file mode 100644
index 000000000000..31ab40d79478
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/gitless/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, fetchFromGitHub
+, python3
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "gitless";
+  version = "0.8.8";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "gitless-vcs";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-xo5EWtP2aN8YzP8ro3bnxZwUGUp0PHD0g8hk+Y+gExE=";
+  };
+
+  nativeBuildInputs = [ python3.pkgs.pythonRelaxDepsHook ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    sh
+    pygit2
+    clint
+  ];
+
+  pythonRelaxDeps = [ "pygit2" ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "gitless"
+  ];
+
+  meta = with lib; {
+    description = "Version control system built on top of Git";
+    homepage = "https://gitless.com/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ cransom ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/applications/version-management/gitless/default.nix b/pkgs/applications/version-management/gitless/default.nix
deleted file mode 100644
index 31ab40d79478..000000000000
--- a/pkgs/applications/version-management/gitless/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib
-, fetchFromGitHub
-, python3
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "gitless";
-  version = "0.8.8";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "gitless-vcs";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-xo5EWtP2aN8YzP8ro3bnxZwUGUp0PHD0g8hk+Y+gExE=";
-  };
-
-  nativeBuildInputs = [ python3.pkgs.pythonRelaxDepsHook ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    sh
-    pygit2
-    clint
-  ];
-
-  pythonRelaxDeps = [ "pygit2" ];
-
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "gitless"
-  ];
-
-  meta = with lib; {
-    description = "Version control system built on top of Git";
-    homepage = "https://gitless.com/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ cransom ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bab69de0df60..12752d2015a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1821,7 +1821,7 @@ with pkgs;
 
   gitfs = callPackage ../tools/filesystems/gitfs { };
 
-  gitless = callPackage ../applications/version-management/gitless { };
+  gitless = callPackage ../applications/version-management/git-and-tools/gitless { };
 
   gitlint = python3Packages.callPackage ../tools/misc/gitlint { };
 
