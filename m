From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] scons: Pick up PATH from build environment
Date: Mon, 13 Feb 2023 23:23:03 +0000
Message-ID: <216241.patch.8cdd45c5e182@nixpkgs.nixlore.dev>
In-Reply-To: <216241@nixpkgs.nixlore.dev>
References: <216241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216241/commits/8cdd45c5e18229a45f5619ee49781a5ea4af09e6
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/scons/common.nix     |  5 ++++
 .../scons/scons-pick-up-env-path.patch        | 24 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/scons/scons-pick-up-env-path.patch

diff --git a/pkgs/development/tools/build-managers/scons/common.nix b/pkgs/development/tools/build-managers/scons/common.nix
index 2fe6d87939c7..7912712ad65d 100644
--- a/pkgs/development/tools/build-managers/scons/common.nix
+++ b/pkgs/development/tools/build-managers/scons/common.nix
@@ -16,6 +16,11 @@ python.pkgs.buildPythonApplication rec {
 
   setupHook = ./setup-hook.sh;
 
+  patches = [
+    # Pick up PATH from build environment
+    ./scons-pick-up-env-path.patch
+  ];
+
   postPatch = lib.optionalString (lib.versionAtLeast version "4.0.0") ''
     substituteInPlace setup.cfg \
       --replace "build/dist" "dist"
diff --git a/pkgs/development/tools/build-managers/scons/scons-pick-up-env-path.patch b/pkgs/development/tools/build-managers/scons/scons-pick-up-env-path.patch
new file mode 100644
index 000000000000..f31f13f73ecc
--- /dev/null
+++ b/pkgs/development/tools/build-managers/scons/scons-pick-up-env-path.patch
@@ -0,0 +1,24 @@
+Pick up PATH from build environment.
+Source: https://github.com/NixOS/nixpkgs/pull/163183#issuecomment-1064534121
+--
+diff --git a/../base/SCons/Platform/posix.py b/SCons/Platform/posix.py
+index 75b6c0b..0bfb461 100644
+--- a/../base/SCons/Platform/posix.py
++++ b/SCons/Platform/posix.py
+@@ -28,6 +28,7 @@ will usually be imported through the generic SCons.Platform.Platform()
+ selection method.
+ """
+ 
++import os
+ import platform
+ import subprocess
+ 
+@@ -82,7 +83,7 @@ def generate(env):
+ 
+     if 'ENV' not in env:
+         env['ENV']        = {}
+-    env['ENV']['PATH']    = '/usr/local/bin:/opt/bin:/bin:/usr/bin:/snap/bin'
++    env['ENV']['PATH']    = os.environ["PATH"]
+     env['OBJPREFIX']      = ''
+     env['OBJSUFFIX']      = '.o'
+     env['SHOBJPREFIX']    = '$OBJPREFIX'
