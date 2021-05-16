From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qtile: 0.0.16 -> 0.0.17
Date: Sun, 16 May 2021 16:22:10 +0000
Message-ID: <123257.patch.c8f8758509a1@nixpkgs.nixlore.dev>
In-Reply-To: <123257@nixpkgs.nixlore.dev>
References: <123257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123257/commits/c8f8758509a1fe9a6ab7a0cefbd23fafdf835cdb
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0002-Restore-PATH-and-PYTHONPATH.patch    | 88 +++++++----------
 .../qtile/0003-Restart-executable.patch       | 48 +++++++---
 ...x-test-propgated-PYTHONPATH-in-Popen.patch | 39 ++++++++
 .../window-managers/qtile/default.nix         | 95 +++++++++++++++----
 pkgs/top-level/all-packages.nix               |  4 +-
 5 files changed, 188 insertions(+), 86 deletions(-)
 create mode 100644 pkgs/applications/window-managers/qtile/0004-Fix-test-propgated-PYTHONPATH-in-Popen.patch

diff --git a/pkgs/applications/window-managers/qtile/0002-Restore-PATH-and-PYTHONPATH.patch b/pkgs/applications/window-managers/qtile/0002-Restore-PATH-and-PYTHONPATH.patch
index 1eaa5b84174c..45acede0ab2d 100644
--- a/pkgs/applications/window-managers/qtile/0002-Restore-PATH-and-PYTHONPATH.patch
+++ b/pkgs/applications/window-managers/qtile/0002-Restore-PATH-and-PYTHONPATH.patch
@@ -1,71 +1,49 @@
-diff --git a/bin/qshell b/bin/qshell
-index 5c652b7a..2d169eb2 100755
---- a/bin/qshell
-+++ b/bin/qshell
-@@ -28,5 +28,6 @@ base_dir = os.path.abspath(os.path.join(this_dir, ".."))
- sys.path.insert(0, base_dir)
+diff --color -ur a/libqtile/scripts/run_cmd.py b/libqtile/scripts/run_cmd.py
+--- a/libqtile/scripts/run_cmd.py	2021-05-16 15:45:58.017328691 +0200
++++ b/libqtile/scripts/run_cmd.py	2021-05-16 15:56:46.402293749 +0200
+@@ -31,6 +31,7 @@
  
- if __name__ == '__main__':
-+    __import__("importlib").import_module("libqtile.utils").restore_os_environment()
-     from libqtile.scripts import qshell
-     qshell.main()
-diff --git a/bin/qtile b/bin/qtile
-index ebc8fab5..08a965ef 100755
---- a/bin/qtile
-+++ b/bin/qtile
-@@ -29,5 +29,6 @@ base_dir = os.path.abspath(os.path.join(this_dir, ".."))
- sys.path.insert(0, base_dir)
  
- if __name__ == '__main__':
+ def run_cmd(opts) -> None:
 +    __import__("importlib").import_module("libqtile.utils").restore_os_environment()
-     from libqtile.scripts import qtile
-     qtile.main()
-diff --git a/bin/qtile-cmd b/bin/qtile-cmd
-index a2136ee6..3d37a6d9 100755
---- a/bin/qtile-cmd
-+++ b/bin/qtile-cmd
-@@ -8,5 +8,6 @@ base_dir = os.path.abspath(os.path.join(this_dir, ".."))
- sys.path.insert(0, base_dir)
+     if opts.socket is None:
+         socket = ipc.find_sockfile()
+     else:
+diff --color -ur a/libqtile/scripts/shell.py b/libqtile/scripts/shell.py
+--- a/libqtile/scripts/shell.py	2021-05-16 15:45:58.017328691 +0200
++++ b/libqtile/scripts/shell.py	2021-05-16 15:55:06.533352005 +0200
+@@ -23,6 +23,7 @@
  
- if __name__ == '__main__':
-+    __import__("importlib").import_module("libqtile.utils").restore_os_environment()
-     from libqtile.scripts import qtile_cmd
-     qtile_cmd.main()
-diff --git a/bin/qtile-run b/bin/qtile-run
-index ac4cb1fd..74c589cb 100755
---- a/bin/qtile-run
-+++ b/bin/qtile-run
-@@ -8,5 +8,6 @@ base_dir = os.path.abspath(os.path.join(this_dir, ".."))
- sys.path.insert(0, base_dir)
  
- if __name__ == '__main__':
+ def qshell(args) -> None:
 +    __import__("importlib").import_module("libqtile.utils").restore_os_environment()
-     from libqtile.scripts import qtile_run
-     qtile_run.main()
-diff --git a/bin/qtile-top b/bin/qtile-top
-index a6251f27..0d524b1d 100755
---- a/bin/qtile-top
-+++ b/bin/qtile-top
-@@ -8,5 +8,6 @@ base_dir = os.path.abspath(os.path.join(this_dir, ".."))
- sys.path.insert(0, base_dir)
+     if args.socket is None:
+         socket = ipc.find_sockfile()
+     else:
+diff --color -ur a/libqtile/scripts/top.py b/libqtile/scripts/top.py
+--- a/libqtile/scripts/top.py	2021-05-16 15:45:58.017328691 +0200
++++ b/libqtile/scripts/top.py	2021-05-16 15:57:57.278664433 +0200
+@@ -140,6 +140,7 @@
+ 
  
- if __name__ == '__main__':
+ def top(opts):
 +    __import__("importlib").import_module("libqtile.utils").restore_os_environment()
-     from libqtile.scripts import qtile_top
-     qtile_top.main()
-diff --git a/libqtile/utils.py b/libqtile/utils.py
-index 2628c898..05117be7 100644
---- a/libqtile/utils.py
-+++ b/libqtile/utils.py
-@@ -270,3 +270,10 @@ def guess_terminal():
-         return terminal
+     if not ENABLED:
+         raise Exception('Could not import tracemalloc')
+     lines = opts.lines
+diff --color -ur a/libqtile/utils.py b/libqtile/utils.py
+--- a/libqtile/utils.py	2021-05-16 15:45:58.017328691 +0200
++++ b/libqtile/utils.py	2021-05-16 15:58:54.392765142 +0200
+@@ -291,6 +291,12 @@
  
      logger.error('Default terminal has not been found.')
-+
+ 
 +def restore_os_environment():
 +    pythonpath = os.environ.pop("QTILE_SAVED_PYTHONPATH", "")
 +    os.environ["PYTHONPATH"] = pythonpath
 +    path = os.environ.pop("QTILE_SAVED_PATH", None)
 +    if path:
 +        os.environ["PATH"] = path
-
+ 
+ def scan_files(dirpath, *names):
+     """
diff --git a/pkgs/applications/window-managers/qtile/0003-Restart-executable.patch b/pkgs/applications/window-managers/qtile/0003-Restart-executable.patch
index c04d8a83c1a2..8ec7644f16fe 100644
--- a/pkgs/applications/window-managers/qtile/0003-Restart-executable.patch
+++ b/pkgs/applications/window-managers/qtile/0003-Restart-executable.patch
@@ -1,13 +1,37 @@
-diff --git a/libqtile/core/manager.py b/libqtile/core/manager.py
-index c22eeb6a..2ffe4eab 100644
---- a/libqtile/core/manager.py
-+++ b/libqtile/core/manager.py
-@@ -278,7 +278,7 @@ class Qtile(CommandObject):
-             logger.error("Unable to pickle qtile state")
-         argv = [s for s in argv if not s.startswith('--with-state')]
-         argv.append('--with-state=' + buf.getvalue().decode())
--        self._restart = (sys.executable, argv)
-+        self._restart = (os.environ.get("QTILE_WRAPPER", "@out@/bin/qtile"), argv[1:])
-         self.stop()
+diff --color -ur a/libqtile/core/lifecycle.py b/libqtile/core/lifecycle.py
+--- a/libqtile/core/lifecycle.py	2021-05-16 15:45:58.021328775 +0200
++++ b/libqtile/core/lifecycle.py	2021-05-16 17:02:02.112047701 +0200
+@@ -25,7 +25,9 @@
  
-     async def finalize(self):
+     def _atexit(self) -> None:
+         if self.behavior is Behavior.RESTART:
+-            argv = [sys.executable] + sys.argv
++            executable = os.environ.get("QTILE_WRAPPER", "@out@/bin/qtile")
++            args = sys.argv[1:]
++            argv = [executable] + args
+             if '--no-spawn' not in argv:
+                 argv.append('--no-spawn')
+             argv = [s for s in argv if not s.startswith('--with-state')]
+@@ -33,7 +35,7 @@
+                 argv.append('--with-state=' + self.state_file)
+             logger.warning('Restarting Qtile with os.execv(...)')
+             # No other code will execute after the following line does
+-            os.execv(sys.executable, argv)
++            os.execv(executable, argv)
+         elif self.behavior is Behavior.TERMINATE:
+             logger.warning('Qtile will now terminate')
+         elif self.behavior is Behavior.NONE:
+diff --color -ur a/libqtile/interactive/iqshell_install.py b/libqtile/interactive/iqshell_install.py
+--- a/libqtile/interactive/iqshell_install.py	2021-05-16 15:45:58.012328587 +0200
++++ b/libqtile/interactive/iqshell_install.py	2021-05-16 17:03:23.286716678 +0200
+@@ -25,8 +25,9 @@
+ 
+ from jupyter_client.kernelspec import install_kernel_spec
+ 
++executable = os.environ.get("QTILE_WRAPPER", "@out@/bin/qtile")
+ kernel_json = {
+-    "argv": [sys.executable, "-m", "libqtile.interactive.iqshell_kernel", "-f", "{connection_file}"],
++    "argv": [executable, "-m", "libqtile.interactive.iqshell_kernel", "-f", "{connection_file}"],
+     "display_name": "iqshell",
+     "language": "qshell",
+ }
diff --git a/pkgs/applications/window-managers/qtile/0004-Fix-test-propgated-PYTHONPATH-in-Popen.patch b/pkgs/applications/window-managers/qtile/0004-Fix-test-propgated-PYTHONPATH-in-Popen.patch
new file mode 100644
index 000000000000..c99cac0dc240
--- /dev/null
+++ b/pkgs/applications/window-managers/qtile/0004-Fix-test-propgated-PYTHONPATH-in-Popen.patch
@@ -0,0 +1,39 @@
+diff --color -ur a/scripts/xephyr b/scripts/xephyr
+--- a/scripts/xephyr	2021-05-18 18:36:57.910662743 +0200
++++ b/scripts/xephyr	2021-05-18 18:44:28.004382216 +0200
+@@ -13,7 +13,7 @@
+ XEPHYR_PID=$!
+ (
+   sleep 1
+-  env DISPLAY=${XDISPLAY} QTILE_XEPHYR=1 ${PYTHON} "${HERE}"/../bin/qtile start -l ${LOG_LEVEL} $@ &
++  env DISPLAY=${XDISPLAY} QTILE_XEPHYR=1 ${PYTHON} "${HERE}"/../bin/qtile start $@ &
+   QTILE_PID=$!
+   env DISPLAY=${XDISPLAY} ${APP} &
+   wait $QTILE_PID
+diff --color -ur a/test/conftest.py b/test/conftest.py
+--- a/test/conftest.py	2021-05-18 18:36:57.915662904 +0200
++++ b/test/conftest.py	2021-05-18 22:12:13.826803443 +0200
+@@ -364,7 +364,7 @@
+ 
+         @Retry(ignore_exceptions=(RuntimeError,), fail_msg='Window never appeared...')
+         def success():
+-            while failed is None or not failed():
++            while failed is not None and not failed():
+                 if len(client.windows()) > start:
+                     return True
+             raise RuntimeError("not here yet")
+@@ -384,10 +384,12 @@
+ 
+         def spawn():
+             nonlocal proc
+-            proc = subprocess.Popen(args, env={"DISPLAY": self.display})
++            pythonpath=os.environ["PYTHONPATH"]
++            print("lol pythonpath : {pythonpath}")
++            proc = subprocess.Popen(args, env={"DISPLAY": self.display, "PYTHONPATH":pythonpath})
+ 
+         def failed():
+-            if proc.poll() is not None:
++            if proc is None or proc.poll() is not None:
+                 return True
+             return False
+ 
diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
index 21059c25afb1..d1c6e8ca523f 100644
--- a/pkgs/applications/window-managers/qtile/default.nix
+++ b/pkgs/applications/window-managers/qtile/default.nix
@@ -1,66 +1,127 @@
-{ lib, fetchFromGitHub, python37Packages, glib, cairo, pango, pkg-config, libxcb, xcbutilcursor }:
+{ lib
+, fetchFromGitHub
+, buildPythonApplication
+, wrapGAppsHook
+, cairo
+, cairocffi
+, dateutil
+, dbus-python
+, glib
+, gobject-introspection
+, libnotify
+, libpulseaudio
+, libxcb
+, mpd2
+, pango
+, pkg-config
+, psutil
+, pygobject3
+, pyxdg
+, setuptools
+, setuptools_scm
+, xcbutilcursor
+, xcffib
 
-let cairocffi-xcffib = python37Packages.cairocffi.override {
+, dbus
+, pytest
+, xcalc
+, xclock
+, xeyes
+, xorgserver
+, xterm
+, xvfb-run
+}:
+let cairocffi-xcffib = cairocffi.override {
     withXcffib = true;
   };
 in
-
-python37Packages.buildPythonApplication rec {
+buildPythonApplication rec {
   name = "qtile-${version}";
-  version = "0.16.0";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "qtile";
     repo = "qtile";
     rev = "v${version}";
-    sha256 = "1klv1k9847nyx71sfrhqyl1k51k2w8phqnp2bns4dvbqii7q125l";
+    sha256 = "0n1scjrk9pwjjivpsvp8gx2yqssk79hgsx5d0dlay9kk7bzvsx0w";
   };
 
   patches = [
     ./0001-Substitution-vars-for-absolute-paths.patch
     ./0002-Restore-PATH-and-PYTHONPATH.patch
     ./0003-Restart-executable.patch
+    ./0004-Fix-test-propgated-PYTHONPATH-in-Popen.patch
   ];
 
   postPatch = ''
     substituteInPlace libqtile/core/manager.py --subst-var-by out $out
     substituteInPlace libqtile/pangocffi.py --subst-var-by glib ${glib.out}
     substituteInPlace libqtile/pangocffi.py --subst-var-by pango ${pango.out}
-    substituteInPlace libqtile/backend/x11/xcursors.py --subst-var-by xcb-cursor ${xcbutilcursor.out}
+    substituteInPlace libqtile/backend/x11/xcursors.py --subst-var-by xcb-cursor ${xcbutilcursor}
+    patchShebangs ./scripts/xephyr
   '';
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ glib libxcb cairo pango python37Packages.xcffib ];
-
-  pythonPath = with python37Packages; [
-    xcffib
+  nativeBuildInputs = [ pkg-config wrapGAppsHook ];
+  buildInputs = [ glib libxcb cairo pango xcffib libpulseaudio ];
+  propagatedBuildInputs = [
     cairocffi-xcffib
-    setuptools
-    setuptools_scm
     dateutil
     dbus-python
+    gobject-introspection
+    libnotify
     mpd2
     psutil
-    pyxdg
     pygobject3
+    pyxdg
+    setuptools
+    setuptools_scm
+    xcffib
   ];
 
+  preBuild = ''
+    ./scripts/ffibuild
+  '';
+
   postInstall = ''
+    echo $PYTHONPATH
     wrapProgram $out/bin/qtile \
       --run 'export QTILE_WRAPPER=$0' \
       --run 'export QTILE_SAVED_PYTHONPATH=$PYTHONPATH' \
       --run 'export QTILE_SAVED_PATH=$PATH'
   '';
 
-  doCheck = false; # Requires X server #TODO this can be worked out with the existing NixOS testing infrastructure.
+  doCheck = true;
+  checkInputs = [
+    dbus
+    libnotify
+    pytest
+    xcalc
+    xcffib
+    xclock
+    xeyes
+    xorgserver
+    xterm
+    xvfb-run
+  ];
+
+  checkPhase = ''
+    mkdir cache
+    export HOME=$(pwd)
+    export XDG_CACHE_HOME="$(pwd)/cache"
+    export SCREEN_SIZE=1920x1080
+    xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
+      --config-file=${dbus.daemon}/share/dbus-1/session.conf \
+     ./scripts/xephyr &
+    pytest
+  '';
 
   meta = with lib; {
     homepage = "http://www.qtile.org/";
     license = licenses.mit;
     description = "A small, flexible, scriptable tiling window manager written in Python";
     platforms = platforms.linux;
-    maintainers = with maintainers; [ kamilchm ];
+    maintainers = with maintainers; [ kamilchm shamilton ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b42f4d528dd..6650cdd68a85 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26763,8 +26763,8 @@ in
 
   qpdfview = libsForQt5.callPackage ../applications/misc/qpdfview {};
 
-  qtile = callPackage ../applications/window-managers/qtile {
-    inherit (xorg) libxcb;
+  qtile = with python38Packages; callPackage ../applications/window-managers/qtile {
+    inherit (xorg) libxcb xcbutilcursor;
   };
 
   vimpc = callPackage ../applications/audio/vimpc { };
