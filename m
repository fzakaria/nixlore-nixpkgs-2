From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/46] libfwnt-python: init at 20220922
Date: Mon, 15 May 2023 13:31:14 +0000
Message-ID: <232046.patch.82822d6a783d@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/82822d6a783d813a81489cec016d76d609f58fd1
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libfwnt-python/default.nix | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfwnt-python/default.nix

diff --git a/pkgs/development/python-modules/libfwnt-python/default.nix b/pkgs/development/python-modules/libfwnt-python/default.nix
new file mode 100644
index 000000000000..8c669e406f1b
--- /dev/null
+++ b/pkgs/development/python-modules/libfwnt-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libfwnt-python";
+
+  version = "20220922";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-SCUK5cNpMNdUAj1PSXhqhgnAV8VWfDf4vYHiasmmXaE=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libfwnt";
+    downloadPage = "https://github.com/libyal/libfwnt/releases";
+    homepage = "https://github.com/libyal/libfwnt/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 448c3bca7ee5..262c203a1096 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5616,6 +5616,8 @@ self: super: with self; {
 
   libfvde-python = callPackage ../development/python-modules/libfvde-python { };
 
+  libfwnt-python = callPackage ../development/python-modules/libfwnt-python { };
+
   libgpiod = toPythonModule (pkgs.libgpiod.override {
     enablePython = true;
     python3 = python;
