From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Fri, 25 Nov 2022 01:50:37 +0000
Message-ID: <202015.c1326941691@nixpkgs.nixlore.dev>
In-Reply-To: <202015@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#issuecomment-1326941691
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the latest commit, `python3Packages.pyqt6` is marked as broken on darwin. In fact, the package could be fixed on aarch64-darwin by applying the following patch to `python3Packages.pyqt-builder`. I simply decided not to do so (also for `qt6.qtwebengine`!) in this PR so as not to not complicate things.

```
diff --git a/pyqtbuild/builder.py b/pyqtbuild/builder.py
index 5650932..a29f8ea 100644
--- a/pyqtbuild/builder.py
+++ b/pyqtbuild/builder.py
@@ -581,12 +581,23 @@ macx {
         except OSError:
             pass
 
+    def _patch_makefiles(self):
+        """ Patch the Makefiles to fix linking issues. """
+
+        for path, subdirs, files in os.walk("."):
+            for name in files:
+                if "Makefile" in name:
+                    self.project.run_command([r"sed -i 's,-l\([^/ ]\+\)\.1,,g' " + os.path.join(path, name)])
+                    self.project.run_command([r"sed -i 's,\(/[^ ]\+\)/lib\([^/ ]\+\)\.dylib,-L\1 -l\2,g' " + os.path.join(path, name)])
+
     def _run_make(self, exe, debug, fatal=True):
         """ Run make against a Makefile to create an executable.  Returns the
         platform specific name of the executable, or None if an executable
         wasn't created.
         """
 
+        self._patch_makefiles()
+
         project = self.project
 
         # Guess the name of make and set the default target and platform
@@ -624,6 +635,8 @@ macx {
         directory.
         """
 
+        self._patch_makefiles()
+
         project = self.project
 
         args = [self._find_make()]
@@ -649,6 +662,8 @@ macx {
         # Build the command line.
         args = [self.qmake]
 
+        args += ['CONFIG+=c++17', 'QMAKE_MACOSX_DEPLOYMENT_TARGET=10.15']
+
         # If the spec is the same as the default then we don't need to specify
         # it.
         if self.spec != self.qt_configuration['QMAKE_SPEC']:

```
