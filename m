From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.debugpy: gate attach support by gdb support
Date: Sat, 21 Jan 2023 04:59:40 +0000
Message-ID: <211878.patch.f958857c2606@nixpkgs.nixlore.dev>
In-Reply-To: <211878@nixpkgs.nixlore.dev>
References: <211878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211878/commits/f958857c2606f93059b8f2c220d44cc1c51fd7a5
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/debugpy/default.nix        | 22 ++++++++++++-------
 .../disable-attach-pid-test-runner.patch      | 12 ++++++++++
 2 files changed, 26 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/python-modules/debugpy/disable-attach-pid-test-runner.patch

diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
index d5f500cb4058..eb7ac559f3c2 100644
--- a/pkgs/development/python-modules/debugpy/default.nix
+++ b/pkgs/development/python-modules/debugpy/default.nix
@@ -13,6 +13,7 @@
 , pytest-xdist
 , pytestCheckHook
 , requests
+, attachToProcessSupport ? lib.meta.availableOn stdenv.hostPlatform gdb
 }:
 
 buildPythonPackage rec {
@@ -30,12 +31,6 @@ buildPythonPackage rec {
   };
 
   patches = [
-    # Hard code GDB path (used to attach to process)
-    (substituteAll {
-      src = ./hardcode-gdb.patch;
-      inherit gdb;
-    })
-
     # Use nixpkgs version instead of versioneer
     (substituteAll {
       src = ./hardcode-version.patch;
@@ -51,7 +46,13 @@ buildPythonPackage rec {
     # To avoid this issue, debugpy should be installed using python.withPackages:
     # python.withPackages (ps: with ps; [ debugpy ])
     ./fix-test-pythonpath.patch
-  ];
+  ]
+  ++ lib.optional attachToProcessSupport (substituteAll {
+    src = ./hardcode-gdb.patch;
+    inherit gdb;
+  })
+  ++ lib.optional (!attachToProcessSupport)
+    ./disable-attach-pid-test-runner.patch;
 
   # Remove pre-compiled "attach" libraries and recompile for host platform
   # Compile flags taken from linux_and_mac/compile_linux.sh & linux_and_mac/compile_mac.sh
@@ -59,6 +60,7 @@ buildPythonPackage rec {
     set -x
     cd src/debugpy/_vendored/pydevd/pydevd_attach_to_process
     rm *.so *.dylib *.dll *.exe *.pdb
+  '' + lib.optionalString attachToProcessSupport ''
     ${stdenv.cc}/bin/c++ linux_and_mac/attach.cpp -Ilinux_and_mac -fPIC -nostartfiles ${{
       "x86_64-linux"   = "-shared -o attach_linux_amd64.so";
       "i686-linux"     = "-shared -o attach_linux_x86.so";
@@ -67,7 +69,7 @@ buildPythonPackage rec {
       "i686-darwin"    = "-std=c++11 -lc -D_REENTRANT -dynamiclib -o attach_x86.dylib";
       "aarch64-darwin" = "-std=c++11 -lc -D_REENTRANT -dynamiclib -o attach_arm64.dylib";
     }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}")}
-  )'';
+  '' + ")";
 
   checkInputs = [
     django
@@ -80,6 +82,10 @@ buildPythonPackage rec {
     requests
   ];
 
+  disabledTestPaths = lib.optionals (!attachToProcessSupport) [
+    "tests/debugpy/test_attach.py"
+  ];
+
   preCheck = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
     # https://github.com/python/cpython/issues/74570#issuecomment-1093748531
     export no_proxy='*';
diff --git a/pkgs/development/python-modules/debugpy/disable-attach-pid-test-runner.patch b/pkgs/development/python-modules/debugpy/disable-attach-pid-test-runner.patch
new file mode 100644
index 000000000000..031215cd42fe
--- /dev/null
+++ b/pkgs/development/python-modules/debugpy/disable-attach-pid-test-runner.patch
@@ -0,0 +1,12 @@
+diff --git a/tests/debug/runners.py b/tests/debug/runners.py
+index 71f985f7..a7661f02 100644
+--- a/tests/debug/runners.py
++++ b/tests/debug/runners.py
+@@ -338,6 +338,6 @@ all_attach_connect = [attach_connect["api"], attach_connect["cli"]]
+ 
+ all_attach_socket = all_attach_listen + all_attach_connect
+ 
+-all_attach = all_attach_socket + [attach_pid]
++all_attach = all_attach_socket
+ 
+ all = all_launch + all_attach
