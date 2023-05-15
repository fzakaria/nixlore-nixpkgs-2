From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/46] libfsfat-python: init at 20220925
Date: Mon, 15 May 2023 13:31:09 +0000
Message-ID: <232046.patch.42ceab0d0a7f@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/42ceab0d0a7f085e4a1d0ac2b39848f95e64524c
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libfsfat-python/default.nix               | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfsfat-python/default.nix

diff --git a/pkgs/development/python-modules/libfsfat-python/default.nix b/pkgs/development/python-modules/libfsfat-python/default.nix
new file mode 100644
index 000000000000..30d0cbad1559
--- /dev/null
+++ b/pkgs/development/python-modules/libfsfat-python/default.nix
@@ -0,0 +1,22 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libfsfat-python";
+
+  version = "20220925";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-dv1pGbNO73xogXrmon1swmjNu5ICEIKKx/D3uWdNNp4=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libfsfat";
+    downloadPage = "https://github.com/libyal/libfsfat/releases";
+    homepage = "https://github.com/libyal/libfsfat/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a0487bab3df..3fb415635f54 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5606,6 +5606,8 @@ self: super: with self; {
 
   libfsext-python = callPackage ../development/python-modules/libfsext-python { };
 
+  libfsfat-python = callPackage ../development/python-modules/libfsfat-python { };
+
   libgpiod = toPythonModule (pkgs.libgpiod.override {
     enablePython = true;
     python3 = python;
