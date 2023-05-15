From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/46] libfsext-python: init at 20220829
Date: Mon, 15 May 2023 13:31:08 +0000
Message-ID: <232046.patch.9279d07d590c@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/9279d07d590c70e4b237bff08f9ced8038288327
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libfsext-python/default.nix               | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfsext-python/default.nix

diff --git a/pkgs/development/python-modules/libfsext-python/default.nix b/pkgs/development/python-modules/libfsext-python/default.nix
new file mode 100644
index 000000000000..54a7acf2c05b
--- /dev/null
+++ b/pkgs/development/python-modules/libfsext-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libfsext-python";
+
+  version = "20220829";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-uldQDxEpImrl5oDw3Sy9Axj+oveqx6jhrS4HMeI/R5M=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libfsext";
+    downloadPage = "https://github.com/libyal/libfsext/releases";
+    homepage = "https://github.com/libyal/libfsext/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3e4df260a87e..9a0487bab3df 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5604,6 +5604,8 @@ self: super: with self; {
 
   libfsapfs-python = callPackage ../development/python-modules/libfsapfs-python { };
 
+  libfsext-python = callPackage ../development/python-modules/libfsext-python { };
+
   libgpiod = toPythonModule (pkgs.libgpiod.override {
     enablePython = true;
     python3 = python;
