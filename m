From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3.pkgs.matplotlib: add build dependencies and fix constraints
Date: Tue, 01 Aug 2023 09:34:23 +0000
Message-ID: <246529.patch.937408f4875d@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/937408f4875dce02500519aa885fdf936449d0db
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matplotlib/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index 2cfd5d21db19..5d4b3bd8d819 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -12,6 +12,7 @@
 , pybind11
 , setuptools
 , setuptools-scm
+, wheel
 
 # native libraries
 , ffmpeg-headless
@@ -113,6 +114,13 @@ buildPythonPackage rec {
       echo "[libs]
       system_freetype=true
       system_qhull=true" > mplsetup.cfg
+    '' +
+    # 1. We can use numpy directly instead of oldest-supported-numpy.
+    # 2. The certify dependency seems to be unnecessary.
+    ''
+      substituteInPlace pyproject.toml \
+        --replace 'oldest-supported-numpy' 'numpy' \
+        --replace '"certifi>=2020.06.20",' ""
     '';
 
   nativeBuildInputs = [
@@ -121,6 +129,7 @@ buildPythonPackage rec {
     setuptools
     setuptools-scm
     numpy
+    wheel
   ] ++ lib.optionals enableGtk3 [
     gobject-introspection
   ];
