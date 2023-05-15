From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/46] libewf-python: init at 20230212
Date: Mon, 15 May 2023 13:31:06 +0000
Message-ID: <232046.patch.98db83b7b144@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/98db83b7b1445d871e7b97be5ab52cb66060bad5
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libewf-python/default.nix  | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/libewf-python/default.nix

diff --git a/pkgs/development/python-modules/libewf-python/default.nix b/pkgs/development/python-modules/libewf-python/default.nix
new file mode 100644
index 000000000000..264ca4215bcf
--- /dev/null
+++ b/pkgs/development/python-modules/libewf-python/default.nix
@@ -0,0 +1,24 @@
+{ buildPythonPackage, fetchPypi, lib, zlib }:
+
+buildPythonPackage rec {
+  pname = "libewf-python";
+
+  version = "20230212";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-a7bPJVovPukGWrOV1peM314w9alB3Kk+Ow1WMlD5+LA=";
+  };
+
+  buildInputs = [ zlib ];
+
+  meta = with lib; {
+    description = "Python bindings module for libewf";
+    downloadPage = "https://github.com/libyal/libewf/releases";
+    homepage = "https://github.com/libyal/libewf/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2d3f1506ee7e..f2868ecb14b9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5595,6 +5595,8 @@ self: super: with self; {
 
   libevtx-python = callPackage ../development/python-modules/libevtx-python { };
 
+  libewf-python = callPackage ../development/python-modules/libewf-python { };
+
   libfdt = toPythonModule (pkgs.dtc.override {
     inherit python;
     pythonSupport = true;
