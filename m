From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/46] libfshfs-python: init at 20220831
Date: Mon, 15 May 2023 13:31:10 +0000
Message-ID: <232046.patch.f58285c21695@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/f58285c21695aa76de39530eeb628c78541e194b
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libfshfs-python/default.nix               | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfshfs-python/default.nix

diff --git a/pkgs/development/python-modules/libfshfs-python/default.nix b/pkgs/development/python-modules/libfshfs-python/default.nix
new file mode 100644
index 000000000000..e67a7582b03d
--- /dev/null
+++ b/pkgs/development/python-modules/libfshfs-python/default.nix
@@ -0,0 +1,23 @@
+{ buildPythonPackage, fetchPypi, lib, zlib }:
+
+buildPythonPackage rec {
+  pname = "libfshfs-python";
+
+  version = "20220831";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-vKZapQz/xK/YrvZ4+rMCdId8j/6EjiBnM4AMwD1E108=";
+  };
+
+  buildInputs = [ zlib ];
+
+  meta = with lib; {
+    description = "Python bindings module for libfshfs";
+    downloadPage = "https://github.com/libyal/libfshfs/releases";
+    homepage = "https://github.com/libyal/libfshfs/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3fb415635f54..4f1fdc72bc24 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5608,6 +5608,8 @@ self: super: with self; {
 
   libfsfat-python = callPackage ../development/python-modules/libfsfat-python { };
 
+  libfshfs-python = callPackage ../development/python-modules/libfshfs-python { };
+
   libgpiod = toPythonModule (pkgs.libgpiod.override {
     enablePython = true;
     python3 = python;
