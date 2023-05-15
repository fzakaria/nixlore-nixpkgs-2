From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/46] libfwsi-python: init at 20230114
Date: Mon, 15 May 2023 13:31:15 +0000
Message-ID: <232046.patch.2229bace3965@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/2229bace396531ee368bcc99dc0dbfa17e284756
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libfwsi-python/default.nix | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfwsi-python/default.nix

diff --git a/pkgs/development/python-modules/libfwsi-python/default.nix b/pkgs/development/python-modules/libfwsi-python/default.nix
new file mode 100644
index 000000000000..891dc3699575
--- /dev/null
+++ b/pkgs/development/python-modules/libfwsi-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libfwsi-python";
+
+  version = "20230114";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-ReYmz0jfoTfkWwjqSaPhzp5x7RE5jTlInGLi324wCQc=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libfwsi";
+    downloadPage = "https://github.com/libyal/libfwsi/releases";
+    homepage = "https://github.com/libyal/libfwsi/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 262c203a1096..e1a8a52dc8ce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5618,6 +5618,8 @@ self: super: with self; {
 
   libfwnt-python = callPackage ../development/python-modules/libfwnt-python { };
 
+  libfwsi-python = callPackage ../development/python-modules/libfwsi-python { };
+
   libgpiod = toPythonModule (pkgs.libgpiod.override {
     enablePython = true;
     python3 = python;
