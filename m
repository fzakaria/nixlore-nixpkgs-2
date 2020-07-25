From: "deliciouslytyped" <47436522+deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] qtile: enable tests and refactor
Date: Sat, 25 Jul 2020 18:29:32 +0000
Message-ID: <93837.patch.5c94538338a9@nixpkgs.nixlore.dev>
In-Reply-To: <93837@nixpkgs.nixlore.dev>
References: <93837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93837/commits/5c94538338a9cd98627b88d60ef625a2e2e41e45
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

refactor:
remove rec and move version into the let expression
rename python37Packages usages to "pypa"

enabled tests:
patch conftest to keep the nix python environment variables, this fixes all the enabled tests
add test dependencies
run pytest with xvfb-run with HOME set for the duration of the test
---
 ...004-Keep-env-in-test-process-spawner.patch | 15 ++++++
 .../window-managers/qtile/default.nix         | 52 ++++++++++++++++---
 2 files changed, 59 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/window-managers/qtile/0004-Keep-env-in-test-process-spawner.patch

diff --git a/pkgs/applications/window-managers/qtile/0004-Keep-env-in-test-process-spawner.patch b/pkgs/applications/window-managers/qtile/0004-Keep-env-in-test-process-spawner.patch
new file mode 100644
index 000000000000..d5e9d4209ffd
--- /dev/null
+++ b/pkgs/applications/window-managers/qtile/0004-Keep-env-in-test-process-spawner.patch
@@ -0,0 +1,15 @@
+diff --git a/test/conftest.py b/test/conftest.py
+index 9a913d5a..c0f70682 100644
+--- a/test/conftest.py
++++ b/test/conftest.py
+@@ -376,7 +376,9 @@ class Qtile:
+ 
+         def spawn():
+             nonlocal proc
+-            proc = subprocess.Popen(args, env={"DISPLAY": self.display})
++            env = dict(os.environ)
++            env.update({"DISPLAY": self.display})
++            proc = subprocess.Popen(args, env=env)
+ 
+         def failed():
+             if proc.poll() is not None:
diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
index eccf5c163a8e..8a9451a7a57e 100644
--- a/pkgs/applications/window-managers/qtile/default.nix
+++ b/pkgs/applications/window-managers/qtile/default.nix
@@ -1,13 +1,20 @@
-{ stdenv, fetchFromGitHub, python37Packages, glib, cairo, pango, pkgconfig, libxcb, xcbutilcursor }:
+{
+stdenv, fetchFromGitHub, python37Packages, glib, cairo, pango, pkgconfig, libxcb, xcbutilcursor,
+# for tests, see http://docs.qtile.org/en/v0.16.0/manual/hacking.html
+xvfb_run, xrandr, xcalc, xeyes, xclock
+}:
 
-let cairocffi-xcffib = python37Packages.cairocffi.override {
+let 
+  pypa = python37Packages;
+  cairocffi-xcffib = python37Packages.cairocffi.override {
     withXcffib = true;
   };
+  version = "0.16.0";
 in
 
-python37Packages.buildPythonApplication rec {
+pypa.buildPythonApplication {
   name = "qtile-${version}";
-  version = "0.16.0";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "qtile";
@@ -20,6 +27,7 @@ python37Packages.buildPythonApplication rec {
     ./0001-Substitution-vars-for-absolute-paths.patch
     ./0002-Restore-PATH-and-PYTHONPATH.patch
     ./0003-Restart-executable.patch
+    ./0004-Keep-env-in-test-process-spawner.patch #TODO attempt to upstream
   ];
 
   postPatch = ''
@@ -32,9 +40,39 @@ python37Packages.buildPythonApplication rec {
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ glib libxcb cairo pango python37Packages.xcffib ];
+  buildInputs = [ glib libxcb cairo pango pypa.xcffib ];
+
+  pythonPath = with pypa; [ xcffib cairocffi-xcffib setuptools setuptools_scm ]; 
+
+  checkInputs = [ pypa.pytest xvfb_run xrandr xcalc xeyes xclock ];
+
+  preCheck = ''
+    HOME=$(mktemp -d) #tests need a home directory
+  '';
+
+  checkPhase = ''
+    runHook preCheck
 
-  pythonPath = with python37Packages; [ xcffib cairocffi-xcffib setuptools setuptools_scm ]; 
+    # TODO This is taken from scripts/ffibuild but excluding the pulse component, which we dont build,
+    # I'm not sure why it doesn't seem to need to be run for the build phase?
+    echo "building pango"
+    python3 ./libqtile/pango_ffi_build.py
+    echo "building xcursors"
+    python3 ./libqtile/backend/x11/xcursors_ffi_build.py
+
+    xvfb-run -s '-screen 0 800x600x24' \
+      pytest -vv \
+        `#These fail during collection due to missing deps` \
+        --ignore=test/test_bar.py \
+        --ignore=test/test_fakescreen.py \
+        --ignore=test/test_images2.py
+
+    runHook postCheck
+  '';
+
+  postCheck = ''
+    HOME=/homeless-shelter
+  '';
 
   postInstall = ''
     wrapProgram $out/bin/qtile \
@@ -43,8 +81,6 @@ python37Packages.buildPythonApplication rec {
       --run 'export QTILE_SAVED_PATH=$PATH'
   '';
 
-  doCheck = false; # Requires X server #TODO this can be worked out with the existing NixOS testing infrastructure.
-
   meta = with stdenv.lib; {
     homepage = "http://www.qtile.org/";
     license = licenses.mit;
