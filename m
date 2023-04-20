From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] rpmlint: init at 2.4.0
Date: Thu, 20 Apr 2023 20:38:21 +0000
Message-ID: <227334.patch.77011cc86687@nixpkgs.nixlore.dev>
In-Reply-To: <227334@nixpkgs.nixlore.dev>
References: <227334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227334/commits/77011cc86687704d8a1e636f65a356bac5a68ed7
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/rpm/lint.nix | 87 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  1 +
 pkgs/top-level/python-packages.nix         |  2 +
 3 files changed, 90 insertions(+)
 create mode 100644 pkgs/tools/package-management/rpm/lint.nix

diff --git a/pkgs/tools/package-management/rpm/lint.nix b/pkgs/tools/package-management/rpm/lint.nix
new file mode 100644
index 000000000000..388db8e45bd0
--- /dev/null
+++ b/pkgs/tools/package-management/rpm/lint.nix
@@ -0,0 +1,87 @@
+{ buildPythonPackage
+, checkbashisms # Not in README
+, cpio
+, fetchFromGitHub
+, fetchpatch
+, lib
+, pybeam
+, pyenchant
+, pytestCheckHook
+, pytest-cov
+, pytest-xdist
+, python
+, python-magic
+, pyxdg
+, rpm
+, tomli
+, tomli-w
+, zstandard
+}:
+
+buildPythonPackage rec {
+  pname = "rpmlint";
+  version = "2.4.0";
+
+  src = fetchFromGitHub {
+    owner = "rpm-software-management";
+    repo = pname;
+    rev = version;
+    hash = "sha256-NzPGIwbxZ7WyVGxdNTIaYbznvZ4WnFuVEgdwlgmJrx4=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "drop pytest-flake8";
+      url = "https://github.com/rpm-software-management/rpmlint/pull/1054.patch";
+      hash = "sha256-Pa6wnW+JFYaVqZwZ756dvd7idAU+5r0tZ4IXfmynR/Q=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace test/test_ldd_parser.py --replace 'def test_ldd_parser_failure():' '@pytest.mark.skipif(True, reason="Inside sandbox /bin/sh is busybox and does not support bash localized string")
+    def test_ldd_parser_failure():'
+  '';
+
+  preBuild = ''
+    substituteInPlace setup.py --replace "   'rpm'," ""
+  '';
+
+  buildInputs = [
+    pybeam
+    pyenchant
+    python-magic
+    pyxdg
+    rpm
+  ]
+  ++ lib.optionals (lib.versionOlder python.version "3.11") [ tomli ]
+  ++ [
+    tomli-w
+    zstandard
+  ];
+
+  nativeCheckInputs = [
+    checkbashisms
+    cpio
+    pytestCheckHook
+    pytest-cov
+    pytest-xdist
+    rpm
+  ];
+
+  meta = with lib; {
+    # metadata from https://rpmfind.net/linux/RPM/fedora/devel/rawhide/x86_64/r/rpmlint-2.4.0-4.fc38.noarch.html
+    description = "Tool for checking common errors in RPM packages";
+    longDescription = ''
+        rpmlint is a tool for checking common errors in RPM packages. Binary
+        and source packages as well as spec files can be checked.
+      '';
+    homepage = "https://github.com/rpm-software-management/rpmlint";
+    downloadPage = "https://github.com/rpm-software-management/rpmlint/releases";
+    changelog = "https://github.com/rpm-software-management/rpmlint/releases/tag/${version}";
+    license = licenses.gpl2Only;
+    maintainers = [];
+    mainProgram = "rpmlint"; # Most tutorials only explain this tools but it is used one time
+    platforms = platforms.unix;
+    sourceProvenance = with sourceTypes; [ fromSource ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01d2e6b48b9a..c65fa6803ab5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12036,6 +12036,7 @@ with pkgs;
   };
 
   rpmdevtools = callPackage ../tools/package-management/rpm/devtools.nix { };
+  rpmlint = with python3Packages; toPythonApplication rpmlint;
 
   rpm-ostree = callPackage ../tools/misc/rpm-ostree {
     gperf = gperf_3_0;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 95587911da54..a5409ecc208c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10701,6 +10701,8 @@ self: super: with self; {
 
   rpmfluff = callPackage ../development/python-modules/rpmfluff { };
 
+  rpmlint = callPackage ../tools/package-management/rpm/lint.nix { };
+
   rpy2 = callPackage ../development/python-modules/rpy2 { };
 
   rpyc = callPackage ../development/python-modules/rpyc { };
