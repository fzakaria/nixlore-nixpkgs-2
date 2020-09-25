From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] git-privacy: init at 2.0.0
Date: Fri, 25 Sep 2020 17:47:14 +0000
Message-ID: <98773.patch.ef6aa9c3db39@nixpkgs.nixlore.dev>
In-Reply-To: <98773@nixpkgs.nixlore.dev>
References: <98773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98773/commits/ef6aa9c3db390d7b58f8792fc5be38e5aaee24cc
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/git-privacy/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/misc/git-privacy/default.nix

diff --git a/pkgs/tools/misc/git-privacy/default.nix b/pkgs/tools/misc/git-privacy/default.nix
new file mode 100644
index 000000000000..90199741e8b0
--- /dev/null
+++ b/pkgs/tools/misc/git-privacy/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonApplication, fetchPypi, pynacl, GitPython, git-filter-repo}:
+
+buildPythonApplication rec {
+  pname = "gitprivacy";
+  version = "2.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1djrhyxssv44cyakjx1cvy3agif1b1jzd0kgf4wh3dgsbwa4x3nn";
+  };
+
+  propagatedBuildInputs = [
+    git-filter-repo
+    GitPython
+    pynacl
+  ];
+
+  meta = with lib; {
+    description = "Redact Git author and committer dates to keep committing behaviour more private.";
+    license = licenses.bsd2;
+    homepage = "https://github.com/EMPRI-DEVOPS/git-privacy";
+    maintainers = with maintainers; [ ajs124 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b1d6353b04f..d314167ee6cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1059,6 +1059,8 @@ in
 
   git-fire = callPackage ../tools/misc/git-fire { };
 
+  git-privacy = python3.pkgs.callPackage ../tools/misc/git-privacy { };
+
   git-repo-updater = python3Packages.callPackage ../development/tools/git-repo-updater { };
 
   git-revise = with python3Packages; toPythonApplication git-revise;
