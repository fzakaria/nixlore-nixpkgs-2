From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/46] libfsntfs-python: init at 20221023
Date: Mon, 15 May 2023 13:31:11 +0000
Message-ID: <232046.patch.1874b742f35c@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/1874b742f35ca3bd79a740fe9360da874aa13e7a
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libfsntfs-python/default.nix              | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfsntfs-python/default.nix

diff --git a/pkgs/development/python-modules/libfsntfs-python/default.nix b/pkgs/development/python-modules/libfsntfs-python/default.nix
new file mode 100644
index 000000000000..06efba106c62
--- /dev/null
+++ b/pkgs/development/python-modules/libfsntfs-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libfsntfs-python";
+
+  version = "20221023";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-tjdkHy/ttKVlGucC9/0bk9ni2J5LdvD07e/mOLX25Zg=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libfsntfs";
+    downloadPage = "https://github.com/libyal/libfsntfs/releases";
+    homepage = "https://github.com/libyal/libfsntfs/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4f1fdc72bc24..2b234b9d85d8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5610,6 +5610,8 @@ self: super: with self; {
 
   libfshfs-python = callPackage ../development/python-modules/libfshfs-python { };
 
+  libfsntfs-python = callPackage ../development/python-modules/libfsntfs-python { };
+
   libgpiod = toPythonModule (pkgs.libgpiod.override {
     enablePython = true;
     python3 = python;
