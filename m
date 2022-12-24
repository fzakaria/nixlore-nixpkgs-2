From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/54] python3Packages.pillow: add patch for CVE-2022-45198, test for CVE-2022-45199
Date: Sat, 24 Dec 2022 16:29:29 +0000
Message-ID: <207588.patch.4f441f3d03f0@nixpkgs.nixlore.dev>
In-Reply-To: <207588@nixpkgs.nixlore.dev>
References: <207588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207588/commits/4f441f3d03f0becd13e040a5987bca68d6df4192
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resurrect mechanism from 20.09 (17a715465bc844b2059f29ea82b8181b1d0f5257)
to fetch binary parts of patches needed for tests.
---
 .../python-modules/pillow/default.nix         | 47 +++++++++++++++++++
 .../python-modules/pillow/generic.nix         |  6 ++-
 2 files changed, 51 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index 47ed191c6d99..835f7f4f1d9c 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -3,6 +3,8 @@
 , buildPythonPackage
 , pythonOlder
 , fetchPypi
+, fetchpatch
+, fetchurl
 , isPyPy
 , defusedxml, olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
 , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
@@ -22,6 +24,51 @@ import ./generic.nix (rec {
     sha256 = "f401ed2bbb155e1ade150ccc63db1a4f6c1909d3d378f7d1235a44e90d75fb97";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2022-45198.patch";
+      url = "https://github.com/python-pillow/Pillow/commit/c9f1b35e981075110a23487a8d4a6cbb59a588ea.patch";
+      hash = "sha256-jaITGw3bc+ntcYgt8NG9H4cgDWCqYKFKqkL4SeqRB6w=";
+    })
+    # this is only the test-case added from the CVE-2022-45199, as
+    # a means to "prove" that 9.1.0 isn't vulnerable
+    (fetchpatch {
+      name = "CVE-2022-45199-test.patch";
+      url = "https://github.com/python-pillow/Pillow/commit/2444cddab2f83f28687c7c20871574acbb6dbcf3.patch";
+      excludes = [
+        "docs/releasenotes/9.3.0.rst"
+        # the "fix"
+        "src/PIL/TiffImagePlugin.py"
+      ];
+      hash = "sha256-P63rLbY2AOEXVDcOCUzwHRH8JmgieAIfGgiXPK7P4O0=";
+    })
+  ];
+
+  # patching mechanism doesn't work with binary files, but the commits contain
+  # example images needed for the accompanying tests, so invent our own mechanism
+  # to put these in place
+  extraPostPatch = lib.concatMapStrings ({commit, sha256, path}: let
+      src = fetchurl {
+        inherit sha256;
+        url = "https://github.com/python-pillow/Pillow/raw/${commit}/${path}";
+      };
+      dest = path;
+    in ''
+      cp ${src} ${dest}
+    ''
+  ) [
+    { # needed by CVE-2022-45198.patch
+      commit = "c9f1b35e981075110a23487a8d4a6cbb59a588ea";
+      sha256 = "sha256-5sijTgmHSsE2P6zwGCHPrtP0lPpZbwtXj66H2sVi7nk=";
+      path = "Tests/images/decompression_bomb_extents.gif";
+    }
+    { # needed by CVE-2022-45199-test.patch
+      commit = "2444cddab2f83f28687c7c20871574acbb6dbcf3";
+      sha256 = "sha256-yqns5o9ETaNDxqf+oqpK53DQO7KhuuScKJoiDTvew5s=";
+      path = "Tests/images/oom-225817ca0f8c663be7ab4b9e717b02c661e66834.tif";
+    }
+  ];
+
   passthru.tests = {
     inherit imageio matplotlib pilkit pydicom reportlab;
   };
diff --git a/pkgs/development/python-modules/pillow/generic.nix b/pkgs/development/python-modules/pillow/generic.nix
index 97c67fd5fa49..d2b28fefd3db 100644
--- a/pkgs/development/python-modules/pillow/generic.nix
+++ b/pkgs/development/python-modules/pillow/generic.nix
@@ -4,19 +4,21 @@
 , src
 , meta
 , passthru ? {}
+, patches ? []
+, extraPostPatch ? ""
 , ...
 }@args:
 
 with args;
 
 buildPythonPackage rec {
-  inherit pname version src meta passthru;
+  inherit pname version src meta passthru patches;
 
   # Disable imagefont tests, because they don't work well with infinality:
   # https://github.com/python-pillow/Pillow/issues/1259
   postPatch = ''
     rm Tests/test_imagefont.py
-  '';
+  '' + extraPostPatch;
 
   # Disable darwin tests which require executables: `iconutil` and `screencapture`
   disabledTests = lib.optionals stdenv.isDarwin [
