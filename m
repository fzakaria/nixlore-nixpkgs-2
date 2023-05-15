From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/46] libphdi-python: init at 20221025
Date: Mon, 15 May 2023 13:31:21 +0000
Message-ID: <232046.patch.01d5610401c9@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/01d5610401c9e84ca3691d4a169c4743faa0bc88
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libphdi-python/default.nix | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libphdi-python/default.nix

diff --git a/pkgs/development/python-modules/libphdi-python/default.nix b/pkgs/development/python-modules/libphdi-python/default.nix
new file mode 100644
index 000000000000..d32fc60e7247
--- /dev/null
+++ b/pkgs/development/python-modules/libphdi-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libphdi-python";
+
+  version = "20221025";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-5FiLLvGv4470DdcKbWLEWpxAfn3aHwBmZuU98mAviGo=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libphdi";
+    downloadPage = "https://github.com/libyal/libphdi/releases";
+    homepage = "https://github.com/libyal/libphdi/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0843b8f799db..8186a3ce302d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5704,6 +5704,8 @@ self: super: with self; {
 
   libolecf-python = callPackage ../development/python-modules/libolecf-python { };
 
+  libphdi-python = callPackage ../development/python-modules/libphdi-python { };
+
 
   libsixel = callPackage ../development/python-modules/libsixel {
     inherit (pkgs) libsixel;
