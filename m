From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/46] libregf-python: init at 20221026
Date: Mon, 15 May 2023 13:31:23 +0000
Message-ID: <232046.patch.e4bb45c8d804@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/e4bb45c8d80400310bb73183c342b818bb00ca16
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libregf-python/default.nix | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libregf-python/default.nix

diff --git a/pkgs/development/python-modules/libregf-python/default.nix b/pkgs/development/python-modules/libregf-python/default.nix
new file mode 100644
index 000000000000..1d5265a2fc31
--- /dev/null
+++ b/pkgs/development/python-modules/libregf-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libregf-python";
+
+  version = "20221026";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-ofTpfiIERGE6YdM3mut/dl0P72tjiwp5tKBB0MaPZ6Q=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libregf";
+    downloadPage = "https://github.com/libyal/libregf/releases";
+    homepage = "https://github.com/libyal/libregf/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b01707302f90..ccbf6554214f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5708,6 +5708,8 @@ self: super: with self; {
 
   libqcow-python = callPackage ../development/python-modules/libqcow-python { };
 
+  libregf-python = callPackage ../development/python-modules/libregf-python { };
+
 
   libsixel = callPackage ../development/python-modules/libsixel {
     inherit (pkgs) libsixel;
