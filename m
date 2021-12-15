From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libsixel: init at 1.10.3
Date: Wed, 15 Dec 2021 23:22:47 +0000
Message-ID: <150911.patch.87c5e90ab72d@nixpkgs.nixlore.dev>
In-Reply-To: <150911@nixpkgs.nixlore.dev>
References: <150911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150911/commits/87c5e90ab72d2bbb023a362572815a3a38efb475
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libsixel/default.nix       | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  5 ++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libsixel/default.nix

diff --git a/pkgs/development/python-modules/libsixel/default.nix b/pkgs/development/python-modules/libsixel/default.nix
new file mode 100644
index 000000000000..7760bb867479
--- /dev/null
+++ b/pkgs/development/python-modules/libsixel/default.nix
@@ -0,0 +1,30 @@
+{ buildPythonPackage
+, lib
+, libsixel
+}:
+
+buildPythonPackage rec {
+  version = libsixel.version;
+  pname = "libsixel";
+
+  src = libsixel.src;
+  sourceRoot = "${src.name}/python";
+
+  prePatch = ''
+    substituteInPlace libsixel/__init__.py --replace \
+      'from ctypes.util import find_library' \
+      'find_library = lambda _x: "${lib.getLib libsixel}/lib/libsixel.so"'
+  '';
+
+  # no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "libsixel" ];
+
+  meta = with lib; {
+    description = "SIXEL graphics encoder/decoder implementation";
+    homepage = "https://github.com/libsixel/libsixel";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rmcgibbo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c18f65d85f71..0017a378973a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4750,6 +4750,11 @@ in {
 
   libsavitar = callPackage ../development/python-modules/libsavitar { };
 
+
+  libsixel = callPackage ../development/python-modules/libsixel {
+    inherit (pkgs) libsixel;
+  };
+
   libselinux = lib.pipe pkgs.libselinux [
     toPythonModule
     (p:
