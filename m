From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/46] libfsapfs-python: init at 20221102
Date: Mon, 15 May 2023 13:31:07 +0000
Message-ID: <232046.patch.cddc84d136be@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/cddc84d136be84d06900bc4e45cd6e2bd9e1e3a5
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libfsapfs-python/default.nix              | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfsapfs-python/default.nix

diff --git a/pkgs/development/python-modules/libfsapfs-python/default.nix b/pkgs/development/python-modules/libfsapfs-python/default.nix
new file mode 100644
index 000000000000..bb0993d07dfd
--- /dev/null
+++ b/pkgs/development/python-modules/libfsapfs-python/default.nix
@@ -0,0 +1,23 @@
+{ buildPythonPackage, fetchPypi, lib, zlib }:
+
+buildPythonPackage rec {
+  pname = "libfsapfs-python";
+
+  version = "20221102";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-v6lD23VJXONC59QC2kkZ2KdThUSXuv7qBdgFXWPu3Wc=";
+  };
+
+  buildInputs = [ zlib ];
+
+  meta = with lib; {
+    description = "Python bindings module for libfsapfs";
+    downloadPage = "https://github.com/libyal/libfsapfs/releases";
+    homepage = "https://github.com/libyal/libfsapfs/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f2868ecb14b9..3e4df260a87e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5602,6 +5602,8 @@ self: super: with self; {
     pythonSupport = true;
   });
 
+  libfsapfs-python = callPackage ../development/python-modules/libfsapfs-python { };
+
   libgpiod = toPythonModule (pkgs.libgpiod.override {
     enablePython = true;
     python3 = python;
