From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/46] libvslvm-python: init at 20221025
Date: Mon, 15 May 2023 13:31:32 +0000
Message-ID: <232046.patch.d87850255419@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/d87850255419d5fde0e1078402ac5199f2fc2a0d
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libvslvm-python/default.nix               | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libvslvm-python/default.nix

diff --git a/pkgs/development/python-modules/libvslvm-python/default.nix b/pkgs/development/python-modules/libvslvm-python/default.nix
new file mode 100644
index 000000000000..5fef421d21b9
--- /dev/null
+++ b/pkgs/development/python-modules/libvslvm-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libvslvm-python";
+
+  version = "20221025";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-IUqSzlsTqZcqYBBXjY4MyRnOL6/Ks4FgBVN3fi70uA8=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libvslvm";
+    downloadPage = "https://github.com/libyal/libvslvm/releases";
+    homepage = "https://github.com/libyal/libvslvm/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 23167ef369df..c7580a6f2a23 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5771,6 +5771,8 @@ self: super: with self; {
 
   libvshadow-python = callPackage ../development/python-modules/libvshadow-python { };
 
+  libvslvm-python = callPackage ../development/python-modules/libvslvm-python { };
+
   libxml2 = (toPythonModule (pkgs.libxml2.override {
     pythonSupport = true;
     inherit python;
