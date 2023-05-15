From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/46] libesedb-python: init at 20220806
Date: Mon, 15 May 2023 13:31:03 +0000
Message-ID: <232046.patch.334e72ed4fce@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/334e72ed4fcea287c4e9f1d36a290d3ccfa089cb
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libesedb-python/default.nix               | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libesedb-python/default.nix

diff --git a/pkgs/development/python-modules/libesedb-python/default.nix b/pkgs/development/python-modules/libesedb-python/default.nix
new file mode 100644
index 000000000000..1325a203d07e
--- /dev/null
+++ b/pkgs/development/python-modules/libesedb-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libesedb-python";
+
+  version = "20220806";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-MJ6xvtuhxuf4sKGQ7aHolu8UlEcmN7dzbStFBSrVU+g=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libesedb";
+    downloadPage = "https://github.com/libyal/libesedb/releases";
+    homepage = "https://github.com/libyal/libesedb/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0dad4bbc03f5..2d511a9ebd2c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5589,6 +5589,8 @@ self: super: with self; {
 
   libevdev = callPackage ../development/python-modules/libevdev { };
 
+  libesedb-python = callPackage ../development/python-modules/libesedb-python { };
+
   libfdt = toPythonModule (pkgs.dtc.override {
     inherit python;
     pythonSupport = true;
