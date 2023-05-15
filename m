From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/46] libfvde-python: init at 20220915
Date: Mon, 15 May 2023 13:31:13 +0000
Message-ID: <232046.patch.1cb01f2722c3@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/1cb01f2722c3b0d327e18d40770ceeb5da427d83
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libfvde-python/default.nix | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfvde-python/default.nix

diff --git a/pkgs/development/python-modules/libfvde-python/default.nix b/pkgs/development/python-modules/libfvde-python/default.nix
new file mode 100644
index 000000000000..0aaac083205b
--- /dev/null
+++ b/pkgs/development/python-modules/libfvde-python/default.nix
@@ -0,0 +1,23 @@
+{ buildPythonPackage, fetchPypi, lib, zlib }:
+
+buildPythonPackage rec {
+  pname = "libfvde-python";
+
+  version = "20220915";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-tEmmSvcse7/oxObigJHcTl00WTDh5oQjX9qSbkomAzM=";
+  };
+
+  buildInputs = [ zlib ];
+
+  meta = with lib; {
+    description = "Python bindings module for libfvde";
+    downloadPage = "https://github.com/libyal/libfvde/releases";
+    homepage = "https://github.com/libyal/libfvde/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e8458701620c..448c3bca7ee5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5614,6 +5614,8 @@ self: super: with self; {
 
   libfsxfs-python = callPackage ../development/python-modules/libfsxfs-python { };
 
+  libfvde-python = callPackage ../development/python-modules/libfvde-python { };
+
   libgpiod = toPythonModule (pkgs.libgpiod.override {
     enablePython = true;
     python3 = python;
