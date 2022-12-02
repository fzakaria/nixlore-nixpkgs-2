From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] git-review: move to git-and-tools
Date: Fri, 02 Dec 2022 02:32:23 +0000
Message-ID: <204038.patch.072e8e4403ed@nixpkgs.nixlore.dev>
In-Reply-To: <204038@nixpkgs.nixlore.dev>
References: <204038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204038/commits/072e8e4403ed9194b24a616e1be7f64c6d4d8927
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git-review/default.nix      | 52 +++++++++++++++++++
 .../version-management/git-review/default.nix | 52 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 53 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/applications/version-management/git-and-tools/git-review/default.nix
 delete mode 100644 pkgs/applications/version-management/git-review/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/git-review/default.nix b/pkgs/applications/version-management/git-and-tools/git-review/default.nix
new file mode 100644
index 000000000000..2650f330c0a9
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/git-review/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, fetchFromGitea
+, buildPythonApplication
+, pbr
+, requests
+, setuptools
+, gitUpdater
+}:
+
+buildPythonApplication rec {
+  pname = "git-review";
+  version = "2.3.1";
+
+  # Manually set version because prb wants to get it from the git
+  # upstream repository (and we are installing from tarball instead)
+  PBR_VERSION = version;
+
+  src = fetchFromGitea {
+    domain = "opendev.org";
+    owner = "opendev";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-C8M4b/paHJB9geizc1eIhXsTuLeeS4dDisCfCQF1RuU=";
+  };
+
+  outputs = [ "out" "man" ];
+
+  nativeBuildInputs = [
+    pbr
+  ];
+
+  propagatedBuildInputs = [
+    requests
+    setuptools # implicit dependency, used to get package version through pkg_resources
+  ];
+
+  # Don't run tests because they pull in external dependencies
+  # (a specific build of gerrit + maven plugins), and I haven't figured
+  # out how to work around this yet.
+  doCheck = false;
+
+  pythonImportsCheck = [ "git_review" ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = with lib; {
+    description = "Tool to submit code to Gerrit";
+    homepage = "https://opendev.org/opendev/git-review";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ kira-bruneau ];
+  };
+}
diff --git a/pkgs/applications/version-management/git-review/default.nix b/pkgs/applications/version-management/git-review/default.nix
deleted file mode 100644
index 2650f330c0a9..000000000000
--- a/pkgs/applications/version-management/git-review/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib
-, fetchFromGitea
-, buildPythonApplication
-, pbr
-, requests
-, setuptools
-, gitUpdater
-}:
-
-buildPythonApplication rec {
-  pname = "git-review";
-  version = "2.3.1";
-
-  # Manually set version because prb wants to get it from the git
-  # upstream repository (and we are installing from tarball instead)
-  PBR_VERSION = version;
-
-  src = fetchFromGitea {
-    domain = "opendev.org";
-    owner = "opendev";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-C8M4b/paHJB9geizc1eIhXsTuLeeS4dDisCfCQF1RuU=";
-  };
-
-  outputs = [ "out" "man" ];
-
-  nativeBuildInputs = [
-    pbr
-  ];
-
-  propagatedBuildInputs = [
-    requests
-    setuptools # implicit dependency, used to get package version through pkg_resources
-  ];
-
-  # Don't run tests because they pull in external dependencies
-  # (a specific build of gerrit + maven plugins), and I haven't figured
-  # out how to work around this yet.
-  doCheck = false;
-
-  pythonImportsCheck = [ "git_review" ];
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = with lib; {
-    description = "Tool to submit code to Gerrit";
-    homepage = "https://opendev.org/opendev/git-review";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ kira-bruneau ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7058151a982d..a310e902b4d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1755,7 +1755,7 @@ with pkgs;
 
   git-repo-updater = python3Packages.callPackage ../applications/version-management/git-and-tools/git-repo-updater { };
 
-  git-review = python3Packages.callPackage ../applications/version-management/git-review { };
+  git-review = python3Packages.callPackage ../applications/version-management/git-and-tools/git-review { };
 
   git-remote-gcrypt = callPackage ../applications/version-management/git-and-tools/git-remote-gcrypt { };
 
