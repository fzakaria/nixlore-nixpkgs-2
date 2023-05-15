From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/46] liblnk-python: init at 20230205
Date: Mon, 15 May 2023 13:31:16 +0000
Message-ID: <232046.patch.91d440012947@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/91d440012947369a2131fc31c707ef911324b251
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/liblnk-python/default.nix  | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/liblnk-python/default.nix

diff --git a/pkgs/development/python-modules/liblnk-python/default.nix b/pkgs/development/python-modules/liblnk-python/default.nix
new file mode 100644
index 000000000000..ebe3a6d04fd9
--- /dev/null
+++ b/pkgs/development/python-modules/liblnk-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "liblnk-python";
+
+  version = "20230205";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-kgLwfYe7MPj5AYmCJMYna+wFMo3V8A62eNVQnVU8J0k=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for liblnk";
+    downloadPage = "https://github.com/libyal/liblnk/releases";
+    homepage = "https://github.com/libyal/liblnk/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e1a8a52dc8ce..4c1447349103 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5636,6 +5636,8 @@ self: super: with self; {
 
   liblarch = callPackage ../development/python-modules/liblarch { };
 
+  liblnk-python = callPackage ../development/python-modules/liblnk-python { };
+
   liblzfse = callPackage ../development/python-modules/liblzfse {
     inherit (pkgs) lzfse;
   };
