From: "Jack O'Sullivan" <jackos1998@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.qemu: init at 0.6.1.0a1
Date: Sat, 07 May 2022 17:38:00 +0000
Message-ID: <171977.patch.1d94c47d699a@nixpkgs.nixlore.dev>
In-Reply-To: <171977@nixpkgs.nixlore.dev>
References: <171977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171977/commits/1d94c47d699aa1a0091526288e65c3cb27f48022
X-GitHub-Login: devplayer0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qemu/default.nix           | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/qemu/default.nix

diff --git a/pkgs/development/python-modules/qemu/default.nix b/pkgs/development/python-modules/qemu/default.nix
new file mode 100644
index 000000000000..3c9c4bfafec2
--- /dev/null
+++ b/pkgs/development/python-modules/qemu/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, pkgs
+, buildPythonPackage
+, pythonOlder
+, fuseSupport ? false, fusepy
+, tuiSupport ? false, urwid, urwid-readline, pygments
+}:
+
+buildPythonPackage rec {
+  pname = "qemu";
+  version = "0.6.1.0a1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
+
+  src = pkgs.qemu.src;
+  prePatch = ''
+    cd python
+  '';
+
+  propagatedBuildInputs = [ ]
+    ++ lib.optionals fuseSupport [ fusepy ]
+    ++ lib.optionals tuiSupport [ urwid urwid-readline pygments ];
+
+  # Project requires avocado-framework for testing
+  doCheck = false;
+
+  pythonImportsCheck = [ "qemu" ];
+
+  meta = with lib; {
+    homepage = "http://www.qemu.org/";
+    description = "Python tooling used by the QEMU project to build, configure, and test QEMU";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ devplayer0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cdb5b38c7b6c..833cf4d4afcf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9558,6 +9558,8 @@ self: super: with self; {
 
   qds_sdk = callPackage ../development/python-modules/qds_sdk { };
 
+  qemu = callPackage ../development/python-modules/qemu { };
+
   qiling = callPackage ../development/python-modules/qiling { };
 
   qimage2ndarray = callPackage ../development/python-modules/qimage2ndarray { };
