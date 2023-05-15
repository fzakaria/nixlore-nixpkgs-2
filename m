From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/46] libevtx-python: init at 20221101
Date: Mon, 15 May 2023 13:31:05 +0000
Message-ID: <232046.patch.641a9fc4188b@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/641a9fc4188b7e128cc9cf4ac334e9a6ba78ea41
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libevtx-python/default.nix | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libevtx-python/default.nix

diff --git a/pkgs/development/python-modules/libevtx-python/default.nix b/pkgs/development/python-modules/libevtx-python/default.nix
new file mode 100644
index 000000000000..802d7f38bc76
--- /dev/null
+++ b/pkgs/development/python-modules/libevtx-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libevtx-python";
+
+  version = "20221101";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-2ABOow7Dq9W2MS4J221OQ6OX1UqQZ9reseZpu7/qDTc=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libevtx";
+    downloadPage = "https://github.com/libyal/libevtx/releases";
+    homepage = "https://github.com/libyal/libevtx/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a90fe8f5a754..2d3f1506ee7e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5593,6 +5593,8 @@ self: super: with self; {
 
   libevt-python = callPackage ../development/python-modules/libevt-python { };
 
+  libevtx-python = callPackage ../development/python-modules/libevtx-python { };
+
   libfdt = toPythonModule (pkgs.dtc.override {
     inherit python;
     pythonSupport = true;
