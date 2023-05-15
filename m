From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/46] libmsiecf-python: init at 20221024
Date: Mon, 15 May 2023 13:31:19 +0000
Message-ID: <232046.patch.afbb79218d1d@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/afbb79218d1d6b91f5d42b3a3cc0c35ea44d0bf0
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libmsiecf-python/default.nix              | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libmsiecf-python/default.nix

diff --git a/pkgs/development/python-modules/libmsiecf-python/default.nix b/pkgs/development/python-modules/libmsiecf-python/default.nix
new file mode 100644
index 000000000000..a5ed494dd4fb
--- /dev/null
+++ b/pkgs/development/python-modules/libmsiecf-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libmsiecf-python";
+
+  version = "20221024";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-8Ch7mVkgUFEFWquOq/oamOTFd63/vQ1QOuxTdVSoiLg=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libmsiecf";
+    downloadPage = "https://github.com/libyal/libmsiecf/releases";
+    homepage = "https://github.com/libyal/libmsiecf/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2bf3533edb4d..2244290015c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5700,6 +5700,8 @@ self: super: with self; {
 
   libsavitar = callPackage ../development/python-modules/libsavitar { };
 
+  libmsiecf-python = callPackage ../development/python-modules/libmsiecf-python { };
+
 
   libsixel = callPackage ../development/python-modules/libsixel {
     inherit (pkgs) libsixel;
