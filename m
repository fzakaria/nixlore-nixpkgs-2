From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] python2Packages.bitbucket-cli: move to top-level
Date: Fri, 31 Dec 2021 10:36:52 +0000
Message-ID: <152907.patch.4acf7d91b3c0@nixpkgs.nixlore.dev>
In-Reply-To: <152907@nixpkgs.nixlore.dev>
References: <152907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152907/commits/4acf7d91b3c0175efe48f47067e95713c3384078
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bitbucket-cli/default.nix  | 24 -----------------
 pkgs/tools/misc/bitbucket-cli/default.nix     | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python2-packages.nix           |  2 --
 4 files changed, 28 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/python-modules/bitbucket-cli/default.nix
 create mode 100644 pkgs/tools/misc/bitbucket-cli/default.nix

diff --git a/pkgs/development/python-modules/bitbucket-cli/default.nix b/pkgs/development/python-modules/bitbucket-cli/default.nix
deleted file mode 100644
index bb1fa1d6c17c..000000000000
--- a/pkgs/development/python-modules/bitbucket-cli/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, isPy3k, requests }:
-
-buildPythonPackage rec {
-  pname = "bitbucket-cli";
-  version = "0.5.1";
-  disabled = isPy3k;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1xmn73x6jirnwfwcdy380ncmkai9f9dhmld6zin01ypbqwgf50fq";
-  };
-
-  propagatedBuildInputs = [ requests ];
-
-  # No tests
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Bitbucket command line interface";
-    homepage = "https://bitbucket.org/zhemao/bitbucket-cli";
-    maintainers = with maintainers; [ refnil ];
-    license = licenses.bsd2;
-  };
-}
diff --git a/pkgs/tools/misc/bitbucket-cli/default.nix b/pkgs/tools/misc/bitbucket-cli/default.nix
new file mode 100644
index 000000000000..4a770b187fe7
--- /dev/null
+++ b/pkgs/tools/misc/bitbucket-cli/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, python2
+}:
+
+python2.pkgs.buildPythonApplication rec {
+  pname = "bitbucket-cli";
+  version = "0.5.1";
+
+  src = python2.pkgs.fetchPypi {
+    inherit pname version;
+    sha256 = "1xmn73x6jirnwfwcdy380ncmkai9f9dhmld6zin01ypbqwgf50fq";
+  };
+
+  propagatedBuildInputs = with python2.pkgs; [
+    requests
+  ];
+
+  # No tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Bitbucket command line interface";
+    homepage = "https://bitbucket.org/zhemao/bitbucket-cli";
+    maintainers = with maintainers; [ refnil ];
+    license = licenses.bsd2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5ae544ba32c..0536fe2b6102 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2192,7 +2192,7 @@ with pkgs;
 
   birdtray = libsForQt5.callPackage ../applications/misc/birdtray { };
 
-  bitbucket-cli = python2Packages.bitbucket-cli;
+  bitbucket-cli = callPackage ../tools/misc/bitbucket-cli { };
 
   bitbucket-server-cli = callPackage ../applications/version-management/git-and-tools/bitbucket-server-cli { };
 
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 1f894f3a14b6..f22de3c301b8 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -30,8 +30,6 @@ with self; with super; {
 
   bitbucket_api = callPackage ../development/python-modules/bitbucket-api { };
 
-  bitbucket-cli = callPackage ../development/python-modules/bitbucket-cli { };
-
   blivet = callPackage ../development/python-modules/blivet { };
 
   box2d = callPackage ../development/python-modules/box2d { };
