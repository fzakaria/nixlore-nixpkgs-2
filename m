From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.pyqt6-builder: init at 1.12.2
Date: Mon, 13 Jun 2022 14:53:39 +0000
Message-ID: <177530.patch.e7ae1de1569c@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530/commits/e7ae1de1569cd31ba2d1879e855a48d7f4b8616d
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qt6 qmake is broken in nixpkgs
instead of qmake, use qmake2cmake + cmake

keep python3Packages.pyqt-builder for pyqt5
---
 .../0001-use-cmake-instead-of-qmake.patch     | 102 ++++++++++++++++++
 .../0002-debug-allow-to-dump-Makefile.patch   |  49 +++++++++
 .../0003-wrap-string-in-quotes.patch          |  28 +++++
 .../0004-find-exe-with-_app-suffix.patch      |  79 ++++++++++++++
 ...ILD_CORES-to-build-faster-by-default.patch |  35 ++++++
 .../0006-nix-use-cmakeFlags.patch             |  34 ++++++
 .../pyqt-builder/0007-nix-use-makeFlags.patch |  38 +++++++
 ...ool-wheel-use-sip-distinfo-from-PATH.patch |  25 +++++
 .../python-modules/pyqt-builder/6.nix         |  42 ++++++++
 9 files changed, 432 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyqt-builder/0001-use-cmake-instead-of-qmake.patch
 create mode 100644 pkgs/development/python-modules/pyqt-builder/0002-debug-allow-to-dump-Makefile.patch
 create mode 100644 pkgs/development/python-modules/pyqt-builder/0003-wrap-string-in-quotes.patch
 create mode 100644 pkgs/development/python-modules/pyqt-builder/0004-find-exe-with-_app-suffix.patch
 create mode 100644 pkgs/development/python-modules/pyqt-builder/0005-nix-use-NIX_BUILD_CORES-to-build-faster-by-default.patch
 create mode 100644 pkgs/development/python-modules/pyqt-builder/0006-nix-use-cmakeFlags.patch
 create mode 100644 pkgs/development/python-modules/pyqt-builder/0007-nix-use-makeFlags.patch
 create mode 100644 pkgs/development/python-modules/pyqt-builder/0008-fix-tool-wheel-use-sip-distinfo-from-PATH.patch
 create mode 100644 pkgs/development/python-modules/pyqt-builder/6.nix

diff --git a/pkgs/development/python-modules/pyqt-builder/0001-use-cmake-instead-of-qmake.patch b/pkgs/development/python-modules/pyqt-builder/0001-use-cmake-instead-of-qmake.patch
new file mode 100644
index 000000000000..3108cec05f4f
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt-builder/0001-use-cmake-instead-of-qmake.patch
@@ -0,0 +1,102 @@
+From cf10caf18ca44c046e91c2cb0923e671846c0cb8 Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Mon, 13 Jun 2022 14:38:51 +0200
+Subject: [PATCH 1/5] use cmake instead of qmake
+
+---
+ pyqtbuild/builder.py | 62 +++++++++++++++++++++++++++++---------------
+ 1 file changed, 41 insertions(+), 21 deletions(-)
+
+diff --git a/pyqtbuild/builder.py b/pyqtbuild/builder.py
+index c3934e0..bad600d 100644
+--- a/pyqtbuild/builder.py
++++ b/pyqtbuild/builder.py
+@@ -60,17 +60,26 @@ class QmakeBuilder(Builder):
+                         os.path.abspath(os.path.dirname(sys.argv[0])),
+                         self._sip_distinfo)
+ 
+-            # Check we have a qmake.
+-            if self.qmake is None:
+-                self.qmake = self._find_exe('qmake')
+-                if self.qmake is None:
+-                    raise PyProjectOptionException('qmake',
+-                            "specify a working qmake or add it to PATH")
+-            elif not self._is_exe(self.qmake):
+-                raise PyProjectOptionException('qmake',
+-                        "'{0}' is not a working qmake".format(self.qmake))
+-
+-            self.qmake = self._quote(os.path.abspath(self.qmake))
++            def find_exe(name):
++                nonlocal self
++                val = None
++                if hasattr(self, name):
++                    val = getattr(self, name)
++                if val is None:
++                    val = self._find_exe(name)
++                    if val is None:
++                        raise PyProjectOptionException(name,
++                            f"specify a working {name} or add it to PATH")
++                elif not self._is_exe(val):
++                    raise PyProjectOptionException(name,
++                        f"'{val}' is not a working {name}")
++                val = self._quote(os.path.abspath(val))
++                return val
++
++            # qmake is still needed. TODO remove?
++            self.qmake = find_exe("qmake")
++            self.qmake2cmake_all = find_exe("qmake2cmake_all")
++            self.cmake = find_exe("cmake")
+ 
+             # Use qmake to get the Qt configuration.
+             self._get_qt_configuration()
+@@ -642,26 +651,37 @@ macx {
+         """ Run qmake against a .pro file.  fatal is set if a qmake failure is
+         considered a fatal error, otherwise False is returned if qmake fails.
+         The current directory must contain the .pro file.
++
++        patched version:
++        run qmake2cmake
++        run cmake
+         """
+ 
+         # Make sure the Makefile doesn't exist.
+         mf_name = 'Makefile'
+         self._remove_file(mf_name)
+ 
+-        # Build the command line.
+-        args = [self.qmake]
+-
+-        # If the spec is the same as the default then we don't need to specify
+-        # it.
+-        if self.spec != self.qt_configuration['QMAKE_SPEC']:
+-            args.append('-spec')
+-            args.append(self.spec)
++        # qmake2cmake_all: *.pro -> CMakeLists.txt
++        args = [self.qmake2cmake_all]
+ 
+-        if recursive:
+-            args.append('-recursive')
++        args.append("--min-qt-version")
++        args.append("6.3.0")
+ 
++        args.append("--main-file")
+         args.append(os.path.basename(pro_name))
+ 
++        args.append(".")
++
++        if self.debug:
++            print(f"pyqtbuild/builder.py: args = {args}")
++        self.project.run_command(args, fatal=fatal)
++
++        # cmake: CMakeLists.txt -> Makefile
++        args = [self.cmake]
++        args.append("-D" + "CMAKE_INSTALL_PREFIX=.") # default is /var/empty
++        args.append(".")
++        if self.debug:
++            print(f"pyqtbuild/builder.py: args = {args}")
+         self.project.run_command(args, fatal=fatal)
+ 
+         # Check that the Makefile was created.
+-- 
+2.36.1
+
diff --git a/pkgs/development/python-modules/pyqt-builder/0002-debug-allow-to-dump-Makefile.patch b/pkgs/development/python-modules/pyqt-builder/0002-debug-allow-to-dump-Makefile.patch
new file mode 100644
index 000000000000..714f35acf02f
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt-builder/0002-debug-allow-to-dump-Makefile.patch
@@ -0,0 +1,49 @@
+From 450e740a4b613b47a153962bd1474956bc3ff394 Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Mon, 13 Jun 2022 14:40:32 +0200
+Subject: [PATCH 2/5] debug: allow to dump Makefile
+
+---
+ pyqtbuild/builder.py | 12 ++++++++++++
+ 1 file changed, 12 insertions(+)
+
+diff --git a/pyqtbuild/builder.py b/pyqtbuild/builder.py
+index bad600d..1111bf6 100644
+--- a/pyqtbuild/builder.py
++++ b/pyqtbuild/builder.py
+@@ -32,6 +32,12 @@ from sipbuild import (Buildable, BuildableModule, Builder, Option, Project,
+ from .installable import QmakeTargetInstallable
+ 
+ 
++def dump_file(file):
++    with open(file, "r") as fh:
++        for num, line in enumerate(fh, start=1):
++            print(f"{file}:{num} {line}", end="")
++
++
+ class QmakeBuilder(Builder):
+     """ A project builder that uses qmake as the underlying build system. """
+ 
+@@ -44,6 +50,9 @@ class QmakeBuilder(Builder):
+         self.qt_version_str = ''
+         self.qt_version_tag = ''
+ 
++        self.debug = os.environ.get("PYQT_BUILDER_DEBUG", False)
++        self.debug_dump_make_files = os.environ.get("PYQT_BUILDER_debug_dump_make_filesS", False)
++
+         # Assume for the moment that this will be found on PATH.
+         self._sip_distinfo = 'sip-distinfo'
+ 
+@@ -686,6 +695,9 @@ macx {
+ 
+         # Check that the Makefile was created.
+         if os.path.isfile(mf_name):
++            if self.debug or self.debug_dump_make_files:
++                print(f"\npyqtbuild/builder.py: Produced Makefile: {mf_name}:")
++                dump_file(mf_name)
+             return True
+ 
+         if fatal:
+-- 
+2.36.1
+
diff --git a/pkgs/development/python-modules/pyqt-builder/0003-wrap-string-in-quotes.patch b/pkgs/development/python-modules/pyqt-builder/0003-wrap-string-in-quotes.patch
new file mode 100644
index 000000000000..efec3aab0add
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt-builder/0003-wrap-string-in-quotes.patch
@@ -0,0 +1,28 @@
+From ee6f2ab530c399b0aaa9d0943f92324990db2b7d Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Mon, 13 Jun 2022 14:41:12 +0200
+Subject: [PATCH 3/5] wrap string in quotes
+
+workaround for bug in qmake2cmake
+---
+ pyqtbuild/builder.py | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/pyqtbuild/builder.py b/pyqtbuild/builder.py
+index 1111bf6..de2fdb1 100644
+--- a/pyqtbuild/builder.py
++++ b/pyqtbuild/builder.py
+@@ -259,7 +259,9 @@ class QmakeBuilder(Builder):
+                     ' '.join(
+                             ['install_' + installable.name
+                                     for installable in project.installables])))
+-            pro_lines.append('distinfo.extra = {}'.format(' '.join(args)))
++            # assume that args is escaped already
++            # see get_sip_distinfo_command_line in sip-6.6.1/sipbuild/project.py
++            pro_lines.append('distinfo.extra = "{}"'.format(' '.join(args)))
+             pro_lines.append(
+                     'distinfo.path = {}'.format(self.qmake_quote(target_dir)))
+             pro_lines.append('INSTALLS += distinfo')
+-- 
+2.36.1
+
diff --git a/pkgs/development/python-modules/pyqt-builder/0004-find-exe-with-_app-suffix.patch b/pkgs/development/python-modules/pyqt-builder/0004-find-exe-with-_app-suffix.patch
new file mode 100644
index 000000000000..f2cf6a41d624
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt-builder/0004-find-exe-with-_app-suffix.patch
@@ -0,0 +1,79 @@
+From a7213604bf26170c59a1c543942d419576130c5f Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Mon, 13 Jun 2022 14:42:37 +0200
+Subject: [PATCH 4/5] find exe with _app suffix
+
+workaround for bug in qmake2cmake
+---
+ pyqtbuild/builder.py | 36 +++++++++++++++++++++++++++++++-----
+ 1 file changed, 31 insertions(+), 5 deletions(-)
+
+diff --git a/pyqtbuild/builder.py b/pyqtbuild/builder.py
+index de2fdb1..1649186 100644
+--- a/pyqtbuild/builder.py
++++ b/pyqtbuild/builder.py
+@@ -611,6 +611,8 @@ macx {
+ 
+         project = self.project
+ 
++        platform_exe = [] # list of candidates
++
+         # Guess the name of make and set the default target and platform
+         # specific name of the executable.
+         if project.py_platform == 'win32':
+@@ -622,15 +624,36 @@ macx {
+                 platform_exe = os.path.join('release', exe + '.exe')
+         else:
+             makefile_target = None
++            # linux/mac: no file extension
++            # qmake2cmake can rename exe to f"{exe}_app"
++            # example: QtQml -> QtQml_app
++            # see qmake2cmake/pro2cmake.py
++            # "# Avoid collision between executable name and QML module directory "
++            # "(QTBUG-98568).\n"
++            # -> use a list of filename candidates
++            exe_candidates = [
++                exe,
++                f"{exe}_app"
++            ]
++            platform_exe = []
+ 
+             if project.py_platform == 'darwin':
+-                platform_exe = os.path.join(exe + '.app', 'Contents', 'MacOS',
+-                        exe)
++                for e in exe_candidates:
++                    platform_exe.append(
++                        os.path.join(exe + '.app', 'Contents', 'MacOS', e)
++                    )
+             else:
+-                platform_exe = os.path.join('.', exe)
++                for e in exe_candidates:
++                    platform_exe.append(
++                        os.path.join('.', e)
++                    )
++
++        if type(platform_exe) == str:
++            platform_exe = [platform_exe]
+ 
+         # Make sure the executable doesn't exist.
+-        self._remove_file(platform_exe)
++        for f in platform_exe:
++            self._remove_file(f)
+ 
+         args = [self._find_make()]
+ 
+@@ -639,7 +662,10 @@ macx {
+ 
+         project.run_command(args, fatal=fatal)
+ 
+-        return platform_exe if os.path.isfile(platform_exe) else None
++        for candidate in platform_exe:
++            if os.path.isfile(candidate):
++                return candidate
++        return None
+ 
+     def _run_project_make(self, install=False):
+         """ Run make on the project.  The Makefile must be in the current
+-- 
+2.36.1
+
diff --git a/pkgs/development/python-modules/pyqt-builder/0005-nix-use-NIX_BUILD_CORES-to-build-faster-by-default.patch b/pkgs/development/python-modules/pyqt-builder/0005-nix-use-NIX_BUILD_CORES-to-build-faster-by-default.patch
new file mode 100644
index 000000000000..2bf1c8eadc56
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt-builder/0005-nix-use-NIX_BUILD_CORES-to-build-faster-by-default.patch
@@ -0,0 +1,35 @@
+From ab7cacc2f72a761a30fa7403d9eb37b1f0ffa75b Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Mon, 13 Jun 2022 14:43:09 +0200
+Subject: [PATCH] nix: use NIX_BUILD_CORES to build faster by default
+
+---
+ pyqtbuild/builder.py | 10 ++++++++++
+ 1 file changed, 10 insertions(+)
+
+diff --git a/pyqtbuild/builder.py b/pyqtbuild/builder.py
+index 1649186..2ba22d0 100644
+--- a/pyqtbuild/builder.py
++++ b/pyqtbuild/builder.py
+@@ -293,8 +293,18 @@ class QmakeBuilder(Builder):
+         options = super().get_options()
+ 
+         # Add our new options.
++
++        default_jobs = 1
++
++        # nix
++        if os.environ.get("enableParallelBuilding", False):
++            n = os.environ.get("NIX_BUILD_CORES", None)
++            if n:
++                default_jobs = int(n)
++
+         options.append(
+                 Option('jobs', option_type=int,
++                        default=default_jobs,
+                         help="run N make jobs in parallel", metavar='N'))
+ 
+         options.append(
+-- 
+2.36.1
+
diff --git a/pkgs/development/python-modules/pyqt-builder/0006-nix-use-cmakeFlags.patch b/pkgs/development/python-modules/pyqt-builder/0006-nix-use-cmakeFlags.patch
new file mode 100644
index 000000000000..37014f9e0b2b
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt-builder/0006-nix-use-cmakeFlags.patch
@@ -0,0 +1,34 @@
+From 93a8a80a80eb70097f0b1b470d64979b9aa2b93a Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Fri, 24 Jun 2022 09:30:32 +0200
+Subject: [PATCH] nix: use cmakeFlags
+
+---
+ pyqtbuild/builder.py | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/pyqtbuild/builder.py b/pyqtbuild/builder.py
+index 2ba22d0..143c0aa 100644
+--- a/pyqtbuild/builder.py
++++ b/pyqtbuild/builder.py
+@@ -25,6 +25,7 @@
+ import os
+ import sys
+ import sysconfig
++import shlex
+ 
+ from sipbuild import (Buildable, BuildableModule, Builder, Option, Project,
+         PyProjectOptionException, UserException)
+@@ -726,6 +727,9 @@ macx {
+         # cmake: CMakeLists.txt -> Makefile
+         args = [self.cmake]
+         args.append("-D" + "CMAKE_INSTALL_PREFIX=.") # default is /var/empty
++        # nix
++        if os.environ.get("cmakeFlags"):
++            args += shlex.split(os.environ.get("cmakeFlags"))
+         args.append(".")
+         if self.debug:
+             print(f"pyqtbuild/builder.py: args = {args}")
+-- 
+2.36.1
+
diff --git a/pkgs/development/python-modules/pyqt-builder/0007-nix-use-makeFlags.patch b/pkgs/development/python-modules/pyqt-builder/0007-nix-use-makeFlags.patch
new file mode 100644
index 000000000000..33e291491655
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt-builder/0007-nix-use-makeFlags.patch
@@ -0,0 +1,38 @@
+From 63207f26eccb7b0201546a5a1bdfafe05dc40a81 Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Fri, 24 Jun 2022 10:11:46 +0200
+Subject: [PATCH] nix: use makeFlags
+
+---
+ pyqtbuild/builder.py | 8 ++++++++
+ 1 file changed, 8 insertions(+)
+
+diff --git a/pyqtbuild/builder.py b/pyqtbuild/builder.py
+index 143c0aa..7f79b21 100644
+--- a/pyqtbuild/builder.py
++++ b/pyqtbuild/builder.py
+@@ -668,6 +668,10 @@ macx {
+ 
+         args = [self._find_make()]
+ 
++        # nix
++        if os.environ.get("makeFlags"):
++            args += shlex.split(os.environ.get("makeFlags"))
++
+         if makefile_target is not None:
+             args.append(makefile_target)
+ 
+@@ -687,6 +691,10 @@ macx {
+ 
+         args = [self._find_make()]
+ 
++        # nix
++        if os.environ.get("makeFlags"):
++            args += shlex.split(os.environ.get("makeFlags"))
++
+         if install:
+             args.append('install')
+         elif project.py_platform != 'win32' and self.jobs:
+-- 
+2.36.1
+
diff --git a/pkgs/development/python-modules/pyqt-builder/0008-fix-tool-wheel-use-sip-distinfo-from-PATH.patch b/pkgs/development/python-modules/pyqt-builder/0008-fix-tool-wheel-use-sip-distinfo-from-PATH.patch
new file mode 100644
index 000000000000..fdcab9ce3585
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt-builder/0008-fix-tool-wheel-use-sip-distinfo-from-PATH.patch
@@ -0,0 +1,25 @@
+From 24317fb31f4a82eeafbeac1edc929200bc349e10 Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Sat, 9 Jul 2022 21:30:46 +0200
+Subject: [PATCH] fix: tool=wheel: use sip-distinfo from PATH
+
+---
+ pyqtbuild/builder.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyqtbuild/builder.py b/pyqtbuild/builder.py
+index 7f79b21..be43eda 100644
+--- a/pyqtbuild/builder.py
++++ b/pyqtbuild/builder.py
+@@ -65,7 +65,7 @@ class QmakeBuilder(Builder):
+             # it.  However for our own frontends we want to use the version
+             # corresponding to the frontend (and, anyway, the frontend may not
+             # be on PATH).
+-            if tool != 'pep517':
++            if not tool in {'pep517', 'wheel'}:
+                 self._sip_distinfo = os.path.join(
+                         os.path.abspath(os.path.dirname(sys.argv[0])),
+                         self._sip_distinfo)
+-- 
+2.36.1
+
diff --git a/pkgs/development/python-modules/pyqt-builder/6.nix b/pkgs/development/python-modules/pyqt-builder/6.nix
new file mode 100644
index 000000000000..e1f2326488fc
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt-builder/6.nix
@@ -0,0 +1,42 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, packaging
+, sip-pyqt6
+}:
+
+buildPythonPackage rec {
+  pname = "pyqt6-builder";
+  version = "1.13.0";
+
+  src = fetchPypi {
+    pname = "PyQt-builder";
+    inherit version;
+    sha256 = "sha256-SHdYDDjOtTIOEps4HQg7CoYBxoFm2LmXB/CPoKFonu8=";
+  };
+
+  patches = [
+    ./0001-use-cmake-instead-of-qmake.patch
+    ./0002-debug-allow-to-dump-Makefile.patch
+    ./0003-wrap-string-in-quotes.patch
+    ./0004-find-exe-with-_app-suffix.patch
+    ./0005-nix-use-NIX_BUILD_CORES-to-build-faster-by-default.patch
+    ./0006-nix-use-cmakeFlags.patch
+    ./0007-nix-use-makeFlags.patch
+    ./0008-fix-tool-wheel-use-sip-distinfo-from-PATH.patch
+  ];
+
+  propagatedBuildInputs = [ packaging sip-pyqt6 ];
+
+  pythonImportsCheck = [ "pyqtbuild" ];
+
+  # There aren't tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "PEP 517 compliant build system for PyQt";
+    homepage = "https://pypi.org/project/PyQt-builder/";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ milahu ];
+  };
+}
