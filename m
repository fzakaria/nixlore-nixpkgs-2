From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/46] libfsxfs-python: init at 20220829
Date: Mon, 15 May 2023 13:31:12 +0000
Message-ID: <232046.patch.30de57759255@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/30de577592558a379db8e553178f55808eabefb4
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libfsxfs-python/default.nix               | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfsxfs-python/default.nix

diff --git a/pkgs/development/python-modules/libfsxfs-python/default.nix b/pkgs/development/python-modules/libfsxfs-python/default.nix
new file mode 100644
index 000000000000..f6f800926940
--- /dev/null
+++ b/pkgs/development/python-modules/libfsxfs-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libfsxfs-python";
+
+  version = "20220829";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-mNvSLO/B69zQILEcVTTbL3YXJJJOm0o74SG2HZ0+U0M=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libfsxfs";
+    downloadPage = "https://github.com/libyal/libfsxfs/releases";
+    homepage = "https://github.com/libyal/libfsxfs/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b234b9d85d8..e8458701620c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5612,6 +5612,8 @@ self: super: with self; {
 
   libfsntfs-python = callPackage ../development/python-modules/libfsntfs-python { };
 
+  libfsxfs-python = callPackage ../development/python-modules/libfsxfs-python { };
+
   libgpiod = toPythonModule (pkgs.libgpiod.override {
     enablePython = true;
     python3 = python;
