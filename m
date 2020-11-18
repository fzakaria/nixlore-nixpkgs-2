From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] snallygaster: init at 0.0.9
Date: Wed, 18 Nov 2020 12:28:38 +0000
Message-ID: <104156.patch.48113ce80608@nixpkgs.nixlore.dev>
In-Reply-To: <104156@nixpkgs.nixlore.dev>
References: <104156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104156/commits/48113ce806084f1e51009834e77981df3439e738
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/snallygaster/default.nix   | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/snallygaster/default.nix

diff --git a/pkgs/development/python-modules/snallygaster/default.nix b/pkgs/development/python-modules/snallygaster/default.nix
new file mode 100644
index 000000000000..d6c9cfe4a3cb
--- /dev/null
+++ b/pkgs/development/python-modules/snallygaster/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, isPy27
+, fetchFromGitHub
+, buildPythonPackage
+, pytestCheckHook
+, urllib3
+, beautifulsoup4
+, dnspython
+# required by tests
+, pycodestyle
+, pyflakes
+, pylint
+, flake8
+, pyupgrade
+}:
+
+buildPythonPackage rec {
+  pname = "snallygaster";
+  version = "0.0.9";
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "hannob";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1gan5asgrxdgfi9lalhxzj3vs7nkazi8nqia36bpz1qb5fz7jrx3";
+  };
+
+  propagatedBuildInputs = [ urllib3 beautifulsoup4 dnspython ];
+
+  checkInputs = [ pytestCheckHook pycodestyle pyflakes pylint flake8 pyupgrade ];
+
+  meta = with lib; {
+    homepage = "https://github.com/hannob/snallygaster";
+    description = "Finds file leaks and other security problems on HTTP servers.";
+    platforms = with platforms; linux ++ darwin;
+    license = licenses.cc0;
+    maintainers = with maintainers; [ veehaitch ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2efe9633b92..653d74991d92 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23731,6 +23731,8 @@ julia_15 = callPackage ../development/compilers/julia/1.5.nix {
 
   squeezelite = callPackage ../applications/audio/squeezelite { };
 
+  snallygaster = with python3Packages; toPythonApplication snallygaster;
+
   ltunify = callPackage ../tools/misc/ltunify { };
 
   src = callPackage ../applications/version-management/src {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e8b4c7391599..55ccbf11a4d2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6709,6 +6709,8 @@ in {
 
   snakeviz = callPackage ../development/python-modules/snakeviz { };
 
+  snallygaster = callPackage ../development/python-modules/snallygaster { };
+
   snapcast = callPackage ../development/python-modules/snapcast { };
 
   snapperGUI = callPackage ../development/python-modules/snappergui { };
