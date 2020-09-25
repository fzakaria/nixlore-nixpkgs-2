From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] git-filter-repo: init at 2.28.0
Date: Fri, 25 Sep 2020 17:47:13 +0000
Message-ID: <98773.patch.f8571e5e20ce@nixpkgs.nixlore.dev>
In-Reply-To: <98773@nixpkgs.nixlore.dev>
References: <98773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98773/commits/f8571e5e20ce3ce7f4593044a901dc0f7c191922
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-filter-repo/default.nix               | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/git-filter-repo/default.nix

diff --git a/pkgs/development/python-modules/git-filter-repo/default.nix b/pkgs/development/python-modules/git-filter-repo/default.nix
new file mode 100644
index 000000000000..2f327d651d80
--- /dev/null
+++ b/pkgs/development/python-modules/git-filter-repo/default.nix
@@ -0,0 +1,26 @@
+{ lib, buildPythonPackage, fetchPypi, setuptools_scm, click }:
+
+buildPythonPackage rec {
+  pname = "git-filter-repo";
+  version = "2.28.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0zgvbyvj3i1k9dkrzhw8r9jrylyb0454ysac8209lj46hcmzfdcv";
+  };
+
+  nativeBuildInputs = [
+    setuptools_scm
+  ];
+
+  propagatedBuildInputs = [
+    click
+  ];
+
+  meta = with lib; {
+    description = "Quickly rewrite git repository history";
+    license = licenses.mit;
+    homepage = "https://github.com/newren/git-filter-repo";
+    maintainers = with maintainers; [ ajs124 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index af2ec27f733b..adee63e7a3af 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2342,6 +2342,8 @@ in {
 
   GitPython = callPackage ../development/python-modules/GitPython { };
 
+  git-filter-repo = callPackage ../development/python-modules/git-filter-repo { };
+
   git-revise = callPackage ../development/python-modules/git-revise { };
 
   git-sweep = callPackage ../development/python-modules/git-sweep { };
