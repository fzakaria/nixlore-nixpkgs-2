From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/46] libevt-python: init at 20221022
Date: Mon, 15 May 2023 13:31:04 +0000
Message-ID: <232046.patch.5032c58d28fa@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/5032c58d28fa3ca969e115063956ffc928ed1535
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libevt-python/default.nix  | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/libevt-python/default.nix

diff --git a/pkgs/development/python-modules/libevt-python/default.nix b/pkgs/development/python-modules/libevt-python/default.nix
new file mode 100644
index 000000000000..4c8eca85bd51
--- /dev/null
+++ b/pkgs/development/python-modules/libevt-python/default.nix
@@ -0,0 +1,22 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libevt-python";
+
+  version = "20221022";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-mzPp2iFc8e60V4oEacai9V0H/xnNzoqMgGTtA9Rkvyc=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libevt";
+    downloadPage = "https://github.com/libyal/libevt/releases";
+    homepage = "https://github.com/libyal/libevt/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2d511a9ebd2c..a90fe8f5a754 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5591,6 +5591,8 @@ self: super: with self; {
 
   libesedb-python = callPackage ../development/python-modules/libesedb-python { };
 
+  libevt-python = callPackage ../development/python-modules/libevt-python { };
+
   libfdt = toPythonModule (pkgs.dtc.override {
     inherit python;
     pythonSupport = true;
