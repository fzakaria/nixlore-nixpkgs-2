From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.sip-pyqt6: init at 6.6.1
Date: Mon, 13 Jun 2022 14:53:40 +0000
Message-ID: <177530.patch.5723a7216f46@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530/commits/5723a7216f463ba45508c13c949b06d5d2966f87
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...abi_version.py-raise-exceptions-from.patch |  57 ++++
 .../sip/debug-dump-generated-files.patch      |  70 +++++
 .../python-modules/sip/debug-wip.patch        |  34 +++
 .../sip/feat-parallel-configure.patch         | 275 ++++++++++++++++++
 .../sip/feat-print-configure-summary.patch    |  46 +++
 .../sip/fix-UserException-text.patch          |  13 +
 .../sip/fix-unbuffer-make-output.patch        |  24 ++
 pkgs/development/python-modules/sip/pyqt6.nix |  42 +++
 pkgs/top-level/python-packages.nix            |   2 +
 9 files changed, 563 insertions(+)
 create mode 100644 pkgs/development/python-modules/sip/abi_version.py-raise-exceptions-from.patch
 create mode 100644 pkgs/development/python-modules/sip/debug-dump-generated-files.patch
 create mode 100644 pkgs/development/python-modules/sip/debug-wip.patch
 create mode 100644 pkgs/development/python-modules/sip/feat-parallel-configure.patch
 create mode 100644 pkgs/development/python-modules/sip/feat-print-configure-summary.patch
 create mode 100644 pkgs/development/python-modules/sip/fix-UserException-text.patch
 create mode 100644 pkgs/development/python-modules/sip/fix-unbuffer-make-output.patch
 create mode 100644 pkgs/development/python-modules/sip/pyqt6.nix

diff --git a/pkgs/development/python-modules/sip/abi_version.py-raise-exceptions-from.patch b/pkgs/development/python-modules/sip/abi_version.py-raise-exceptions-from.patch
new file mode 100644
index 000000000000..0d6b49424670
--- /dev/null
+++ b/pkgs/development/python-modules/sip/abi_version.py-raise-exceptions-from.patch
@@ -0,0 +1,57 @@
+From c6cc3a790734d754845785d2556eaaa3d3cc4c1b Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Thu, 7 Jul 2022 20:10:23 +0200
+Subject: [PATCH] sipbuild/module/abi_version.py: raise exceptions from None
+
+---
+ sipbuild/module/abi_version.py | 10 +++++-----
+ 1 file changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/sipbuild/module/abi_version.py b/sipbuild/module/abi_version.py
+index 827a8e0..51ea381 100644
+--- a/sipbuild/module/abi_version.py
++++ b/sipbuild/module/abi_version.py
+@@ -61,11 +61,11 @@ def get_sip_module_version(abi_major_version):
+     # These are internal errors and should never happen.
+     if abi_minor_version is None:
+         raise ValueError(
+-                f"'SIP_ABI_MINOR_VERSION' not found for ABI {abi_major_version}")
++                f"'SIP_ABI_MINOR_VERSION' not found for ABI {abi_major_version}") from None
+ 
+     if patch_version is None:
+         raise ValueError(
+-                f"'SIP_MODULE_PATCH_VERSION' not found for ABI {abi_major_version}")
++                f"'SIP_MODULE_PATCH_VERSION' not found for ABI {abi_major_version}") from None
+ 
+     return f'{abi_major_version}.{abi_minor_version}.{patch_version}'
+ 
+@@ -80,7 +80,7 @@ def resolve_abi_version(abi_version, module=True):
+ 
+         if not os.path.isdir(get_module_source_dir(abi_major_version)):
+             raise UserException(
+-                    f"'{abi_version}' is not a supported ABI version")
++                    f"'{abi_version}' is not a supported ABI version") from None
+ 
+         if len(parts) == 1:
+             minimum_minor_version = 0
+@@ -92,7 +92,7 @@ def resolve_abi_version(abi_version, module=True):
+ 
+             if len(parts) > 2 or minimum_minor_version is None:
+                 raise UserException(
+-                        f"'{abi_version}' is not a valid ABI version")
++                        f"'{abi_version}' is not a valid ABI version") from None
+     else:
+         abi_major_version = sorted(os.listdir(_module_source_dir), key=int)[-1]
+         minimum_minor_version = 0
+@@ -103,7 +103,7 @@ def resolve_abi_version(abi_version, module=True):
+ 
+     # Check we meet the minimum requirement.
+     if int(abi_minor_version) < minimum_minor_version:
+-        raise UserException(f"'{abi_version}' is not a supported ABI version")
++        raise UserException(f"'{abi_version}' is not a supported ABI version") from None
+ 
+     if module:
+         # Return the module's version.
+-- 
+2.36.1
+
diff --git a/pkgs/development/python-modules/sip/debug-dump-generated-files.patch b/pkgs/development/python-modules/sip/debug-dump-generated-files.patch
new file mode 100644
index 000000000000..b9ed480f66e8
--- /dev/null
+++ b/pkgs/development/python-modules/sip/debug-dump-generated-files.patch
@@ -0,0 +1,70 @@
+From 4aca4a966ebdc8fbf6ac0b88c0b92d660bce6117 Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Mon, 13 Jun 2022 22:56:44 +0200
+Subject: [PATCH 3/4] debug: dump generated files on SIP_DEBUG_DUMP_FILES
+
+---
+ sipbuild/bindings.py | 22 ++++++++++++++++++++++
+ 1 file changed, 22 insertions(+)
+
+diff --git a/sipbuild/bindings.py b/sipbuild/bindings.py
+index 0b5f72a..80844da 100644
+--- a/sipbuild/bindings.py
++++ b/sipbuild/bindings.py
+@@ -35,6 +35,13 @@ from .module import copy_nonshared_sources
+ from .version import SIP_VERSION
+ 
+ 
++def dump_file(file):
++    "print file contents with line numbers"
++    with open(file, "r") as fh:
++        for num, line in enumerate(fh, start=1):
++            print(f"{file}:{num} {line}", end="")
++
++
+ class Bindings(Configurable):
+     """ The encapsulation of a module's bindings. """
+ 
+@@ -125,6 +132,7 @@ class Bindings(Configurable):
+ 
+         self.project = project
+         self.name = name
++        self.debug_dump_files = os.environ.get("SIP_DEBUG_DUMP_FILES", False)
+ 
+         self.initialise_options(kwargs)
+ 
+@@ -201,6 +209,9 @@ class Bindings(Configurable):
+             generateExtracts(pt, extracts)
+ 
+         # Generate any type hints file.
++        # NOTE(milahu) the *.pyi files are included
++        # in the official PyQt6 wheel release from pypi.org
++        # but they are not built with our config
+         if self.pep484_pyi and not self.internal:
+             project.progress(
+                     "Generating the {0} .pyi file".format(buildable.target))
+@@ -223,10 +234,21 @@ class Bindings(Configurable):
+ 
+         if header:
+             buildable.headers.append(header)
++            if self.debug_dump_files:
++                print(f"sipbuild/bindings.py: {self.name}: Generated header file: {header}")
++                dump_file(header)
+ 
+         buildable.headers.extend(self.headers)
++        if self.debug_dump_files:
++            for f in self.headers:
++                print(f"sipbuild/bindings.py: {self.name}: Extra header file: {f}")
++                dump_file(f)
+ 
+         buildable.sources.extend(sources)
++        if self.debug_dump_files:
++            for f in sources:
++                print(f"sipbuild/bindings.py: {self.name}: Generated source file: {f}")
++                dump_file(f)
+ 
+         # Add the sip module code if it is not shared.
+         buildable.include_dirs.append(buildable.build_dir)
+-- 
+2.36.1
+
diff --git a/pkgs/development/python-modules/sip/debug-wip.patch b/pkgs/development/python-modules/sip/debug-wip.patch
new file mode 100644
index 000000000000..e2969a13ab80
--- /dev/null
+++ b/pkgs/development/python-modules/sip/debug-wip.patch
@@ -0,0 +1,34 @@
+diff --git a/sipbuild/module/abi_version.py b/sipbuild/module/abi_version.py
+index 51ea381..779affa 100644
+--- a/sipbuild/module/abi_version.py
++++ b/sipbuild/module/abi_version.py
+@@ -103,7 +103,7 @@ def resolve_abi_version(abi_version, module=True):
+ 
+     # Check we meet the minimum requirement.
+     if int(abi_minor_version) < minimum_minor_version:
+-        raise UserException(f"'{abi_version}' is not a supported ABI version") from None
++        raise UserException(f"{abi_major_version}.{abi_minor_version} is not a supported ABI version. Minimum ABI version: {abi_major_version}.{minimum_minor_version}. Please update sip") from None
+ 
+     if module:
+         # Return the module's version.
+diff --git a/sipbuild/project.py b/sipbuild/project.py
+index 629d0b2..6e6ce5b 100644
+--- a/sipbuild/project.py
++++ b/sipbuild/project.py
+@@ -160,6 +160,7 @@ class Project(AbstractProject, Configurable):
+         Option('quiet', option_type=bool,
+                 help="disable all progress messages"),
+         Option('verbose', option_type=bool,
++                default=os.environ.get("SIP_DEBUG"),
+                 help="enable verbose progress messages"),
+         Option('name', help="the name used in sdist and wheel file names",
+                 metavar="NAME", tools=['sdist', 'wheel']),
+@@ -878,7 +879,7 @@ class Project(AbstractProject, Configurable):
+ 
+         # Add the user configurable options to the parser.
+         all_options = {}
+-        
++
+         options = self.get_options()
+         if len(self.bindings) < 2:
+             # Remove the options that only make sense where the project has
diff --git a/pkgs/development/python-modules/sip/feat-parallel-configure.patch b/pkgs/development/python-modules/sip/feat-parallel-configure.patch
new file mode 100644
index 000000000000..3130e36d1f0b
--- /dev/null
+++ b/pkgs/development/python-modules/sip/feat-parallel-configure.patch
@@ -0,0 +1,275 @@
+From 3b86b3489dcbdcef3a83312cd168e05458a0d0ad Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Fri, 17 Jun 2022 19:36:20 +0200
+Subject: [PATCH] feat: parallel configure
+
+---
+ sipbuild/abstract_project.py |  61 +++++++++++----
+ sipbuild/bindings.py         |   1 +
+ sipbuild/project.py          | 144 ++++++++++++++++++++++++++++++++++-
+ 3 files changed, 187 insertions(+), 19 deletions(-)
+
+diff --git a/sipbuild/abstract_project.py b/sipbuild/abstract_project.py
+index 5e5b055..331e179 100644
+--- a/sipbuild/abstract_project.py
++++ b/sipbuild/abstract_project.py
+@@ -112,16 +112,31 @@ class AbstractProject(ABC):
+ 
+             module_name = name[:-3]
+             object_name = None
++            module = None
++
++            # try to import project from $PYTHONPATH
++            # -> export PYTHONPATH="$PWD:$PYTHONPATH"
++            # where $PWD is the folder with project.py
++            if module_name == "project":
++                try:
++                    import project
++                    # static import -> enable parallel configure + codegen
++                    # check later with pickle.dumps
++                    module = project
++                except ImportError:
++                    pass
++
++            if module is None:
++                # Try and import the .py file.
++                spec = importlib.util.spec_from_file_location(module_name, name)
++                module = importlib.util.module_from_spec(spec)
++
++                try:
++                    spec.loader.exec_module(module)
++                except Exception as e:
++                    raise UserException("Unable to import '{0}'".format(name),
++                            detail=str(e))
+ 
+-            # Try and import the .py file.
+-            spec = importlib.util.spec_from_file_location(module_name, name)
+-            module = importlib.util.module_from_spec(spec)
+-
+-            try:
+-                spec.loader.exec_module(module)
+-            except Exception as e:
+-                raise UserException("Unable to import '{0}'".format(name),
+-                        detail=str(e))
+         else:
+             # Extract the module and any object name.
+             parts = name.split(':')
+@@ -133,13 +148,27 @@ class AbstractProject(ABC):
+             module_name = parts[0]
+             object_name = parts[1] if len(parts) == 2 else None
+ 
+-            # Try and import the module.
+-            try:
+-                module = importlib.import_module(module_name)
+-            except ImportError as e:
+-                raise UserException(
+-                        "Unable to import '{0}'".format(module_name),
+-                        detail=str(e))
++            # try to import project.py from $PYTHONPATH
++            # -> export PYTHONPATH="$PWD:$PYTHONPATH" (or similar)
++            module = None
++            if module_name == "project":
++                try:
++                    import project
++                    # this "static import" of project allows parallel configure + codegen
++                    print(f"sipbuild/abstract_project.py: import_callable: import project: ok")
++                    module = project
++                except ImportError as e:
++                    print(f"sipbuild/abstract_project.py: import_callable: import project: fail")
++                    pass
++
++            if module is None:
++                # Try and import the module.
++                try:
++                    module = importlib.import_module(module_name)
++                except ImportError as e:
++                    raise UserException(
++                            "Unable to import '{0}'".format(module_name),
++                            detail=str(e))
+ 
+         # Get the callable object from the module.
+         if object_name is None:
+diff --git a/sipbuild/bindings.py b/sipbuild/bindings.py
+index 80844da..a7d6cff 100644
+--- a/sipbuild/bindings.py
++++ b/sipbuild/bindings.py
+@@ -162,6 +162,7 @@ class Bindings(Configurable):
+         """
+ 
+         project = self.project
++        # NOTE project must be read-only for parallel processing
+ 
+         # The old parser had no concept of the encoding of a .sip file.  For
+         # the moment we say that files should be UTF-8.  If that proves to be a
+diff --git a/sipbuild/project.py b/sipbuild/project.py
+index 7f28d71..629d0b2 100644
+--- a/sipbuild/project.py
++++ b/sipbuild/project.py
+@@ -30,6 +30,10 @@ import sys
+ import sysconfig
+ import tempfile
+ import warnings
++import multiprocessing
++import pickle
++import io
++import time
+ 
+ from .abstract_builder import AbstractBuilder
+ from .abstract_project import AbstractProject
+@@ -42,6 +46,44 @@ from .pyproject import (PyProjectException, PyProjectOptionException,
+         PyProjectUndefinedOptionException)
+ 
+ 
++# Checking bindings is CPU-bound -> use multiprocess, not threads
++def update_buildable_bindings_worker(binding):
++    name = binding.name
++    print(f"Checking the {name} bindings ...")
++    sys.stdout.flush()
++    # note: dont patch sys.stdout
++    # as sys.stdout.encoding is needed in: yield str(line
++    outbuf = io.StringIO()
++    sys.stdout.write = outbuf.write
++    sys.stderr.write = outbuf.write
++
++    t1 = time.time()
++    is_buildable = binding.is_buildable()
++    t2 = time.time()
++
++    dt = t2 - t1
++    output = outbuf.getvalue()
++    return (binding, is_buildable, output, dt)
++
++
++def print_message_serial_processing():
++    print()
++    print("sipbuild: slow path. will configure and generate bindings by serial processing.")
++    print("To enable parallel configure and generate, try adding this to your build env:")
++    print('  export PYTHONPATH="$PWD:$PYTHONPATH"')
++    print("... where $PWD is the directory of your project.py file.")
++    print()
++
++
++def print_message_parallel_processing():
++    print()
++    print("sipbuild: fast path. will configure and generate bindings by parallel processing.")
++    print("This is experimental and may cause build errors.")
++    print("To force serial configure, run:")
++    print('  SIP_SERIAL_CONFIGURE=1 sip')
++    print()
++
++
+ class Project(AbstractProject, Configurable):
+     """ Encapsulate a project containing one or more sets of bindings. """
+ 
+@@ -650,9 +692,105 @@ class Project(AbstractProject, Configurable):
+         if self.enable:
+             return
+ 
+-        for b in list(self.bindings.values()):
+-            if not b.is_buildable():
+-                del self.bindings[b.name]
++        if False:
++            # debug: build only some bindings
++            build_only_n_bindings = 3
++            for key in list(self.bindings.keys())[build_only_n_bindings:]:
++                del self.bindings[key]
++
++        # TODO use option --jobs
++        num_jobs = 1
++        max_num_jobs = multiprocessing.cpu_count()
++
++        # nix
++        if os.environ.get("enableParallelBuilding", False):
++            n = os.environ.get("NIX_BUILD_CORES", None)
++            if n:
++                num_jobs = int(n)
++
++        num_jobs = min(num_jobs, max_num_jobs) # sanitize
++
++        enable_parallel = False
++        try:
++            # pickle fails with dynamic import
++            # see abstract_project.py -> def import_callable
++            # multiprocessing uses pickle for IPC
++            pickle.dumps(self.bindings)
++            enable_parallel = True
++        except pickle.PicklingError:
++            pass
++
++        binding_is_buildable = dict()
++
++        if os.environ.get("SIP_SERIAL_CONFIGURE"):
++            enable_parallel = False
++
++        if not enable_parallel or num_jobs == 1:
++            # serial processing
++            print()
++            print(f"Checking {len(self.bindings)} bindings with serial processing.")
++            print_message_serial_processing()
++            print()
++            for b in list(self.bindings.values()):
++                is_buildable = b.is_buildable()
++                binding_is_buildable[b.name] = is_buildable
++
++        else:
++            # parallel processing
++            # TODO freeze binding.project before passing to parallel worker
++            # mutating project from worker is not supported
++            # https://stackoverflow.com/questions/30190069/make-an-object-immutable
++            print_message_parallel_processing()
++            updated_bindings = dict()
++            pool = multiprocessing.Pool(num_jobs)
++            bindings_list = list(self.bindings.values())
++            print()
++            print(f"Checking {len(bindings_list)} bindings with parallel processing in {num_jobs} processes ...")
++            print()
++            sys.stdout.flush() # flush before patching sys.stdout.write
++
++            # Check bindings
++            is_buildable_iter = pool.imap_unordered(update_buildable_bindings_worker, bindings_list)
++
++            t1 = time.time()
++            dt_cpu = 0
++            for (binding, is_buildable, output, dt) in is_buildable_iter:
++                name = binding.name
++                binding_is_buildable[name] = is_buildable
++                updated_bindings[name] = binding
++                dt_cpu += dt
++                print()
++                print(output)
++                print(f"Checking the {name} bindings done after {dt:.2f} seconds.")
++
++                if is_buildable:
++                    print(f"The {name} bindings can be built.")
++                else:
++                    print(f"The {name} bindings can not be built.")
++                print()
++                print(f"Checking done for {len(binding_is_buildable)} of {len(bindings_list)} bindings.")
++                print()
++            t2 = time.time()
++            dt = t2 - t1
++            print(f"Checking done for all bindings.")
++            print()
++            print(f"Checking {len(bindings_list)} bindings took {dt:.2f} seconds.")
++            print()
++            # worker can mutate bindings
++            # example: modify binding.disabled_features
++            # -> return mutated bindings back to project
++
++            for name in self.bindings.keys():
++                self.bindings[name] = updated_bindings[name]
++
++        # keep all binding names for "Configure summary"
++        self.all_binding_names = list(self.bindings.keys())
++
++        # checking done. now we can mutate self.bindings
++        for name in self.all_binding_names:
++            is_buildable = binding_is_buildable[name]
++            if not is_buildable:
++                del self.bindings[name]
+ 
+         if len(self.bindings) == 0:
+             raise UserException("There are no bindings that can be built")
+-- 
+2.36.1
+
diff --git a/pkgs/development/python-modules/sip/feat-print-configure-summary.patch b/pkgs/development/python-modules/sip/feat-print-configure-summary.patch
new file mode 100644
index 000000000000..0af226e4de56
--- /dev/null
+++ b/pkgs/development/python-modules/sip/feat-print-configure-summary.patch
@@ -0,0 +1,46 @@
+From 90b10d5550446601832e7c10c8e8f08f6f68bed0 Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Fri, 17 Jun 2022 18:43:09 +0200
+Subject: [PATCH 2/4] feat: print configure summary
+
+---
+ sipbuild/project.py | 16 +++++++++++++---
+ 1 file changed, 13 insertions(+), 3 deletions(-)
+
+diff --git a/sipbuild/project.py b/sipbuild/project.py
+index 9c48ddd..7f28d71 100644
+--- a/sipbuild/project.py
++++ b/sipbuild/project.py
+@@ -164,6 +164,7 @@ class Project(AbstractProject, Configurable):
+         self.root_dir = os.getcwd()
+         self.bindings = collections.OrderedDict()
+         self.bindings_factories = []
++        self.all_binding_names = []
+         self.builder = None
+         self.buildables = []
+         self.installables = []
+@@ -617,9 +618,18 @@ class Project(AbstractProject, Configurable):
+         self.verify_configuration(tool)
+ 
+         if tool in Option.BUILD_TOOLS and self.bindings:
+-            self.progress(
+-                    "These bindings will be built: {}.".format(
+-                            ', '.join(self.bindings.keys())))
++            print("\n\n" + "---- Configure summary ----")
++            print("\n" + "These bindings will be built:" + "\n")
++            for name in self.all_binding_names:
++                is_buildable = name in self.bindings
++                x = "x" if is_buildable else " "
++                disabled_features_str = ""
++                if is_buildable:
++                    binding = self.bindings[name]
++                    if binding.disabled_features:
++                        disabled_features_str = ". disabled features: " + ", ".join(binding.disabled_features)
++                print(f"  [{x}] {name}{disabled_features_str}")
++            print("\n")
+ 
+     def update(self, tool):
+         """ This should be re-implemented by any user supplied sub-class to
+-- 
+2.36.1
+
diff --git a/pkgs/development/python-modules/sip/fix-UserException-text.patch b/pkgs/development/python-modules/sip/fix-UserException-text.patch
new file mode 100644
index 000000000000..be5d1a13711e
--- /dev/null
+++ b/pkgs/development/python-modules/sip/fix-UserException-text.patch
@@ -0,0 +1,13 @@
+diff --git a/sipbuild/exceptions.py b/sipbuild/exceptions.py
+index 20763a1..838828c 100755
+--- a/sipbuild/exceptions.py
++++ b/sipbuild/exceptions.py
+@@ -33,7 +33,7 @@ class UserException(Exception):
+         optional detail.
+         """
+ 
+-        super().__init__()
++        super().__init__(text)
+ 
+         self.text = text
+         self.detail = detail
diff --git a/pkgs/development/python-modules/sip/fix-unbuffer-make-output.patch b/pkgs/development/python-modules/sip/fix-unbuffer-make-output.patch
new file mode 100644
index 000000000000..01114dafb9af
--- /dev/null
+++ b/pkgs/development/python-modules/sip/fix-unbuffer-make-output.patch
@@ -0,0 +1,24 @@
+From ad940395f0eb2ad7774d327af0a7895b6db02236 Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Fri, 17 Jun 2022 18:45:14 +0200
+Subject: [PATCH 1/4] fix: unbuffer make output
+
+---
+ sipbuild/project.py | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/sipbuild/project.py b/sipbuild/project.py
+index b63fae3..9c48ddd 100644
+--- a/sipbuild/project.py
++++ b/sipbuild/project.py
+@@ -564,6 +564,7 @@ class Project(AbstractProject, Configurable):
+         for line in self.read_command_pipe(args, and_stderr=True, fatal=fatal):
+             if self.verbose:
+                 sys.stdout.write(line)
++                sys.stdout.flush() # unbuffer output from make
+ 
+     def setup(self, pyproject, tool, tool_description):
+         """ Complete the configuration of the project. """
+-- 
+2.36.1
+
diff --git a/pkgs/development/python-modules/sip/pyqt6.nix b/pkgs/development/python-modules/sip/pyqt6.nix
new file mode 100644
index 000000000000..b35760889814
--- /dev/null
+++ b/pkgs/development/python-modules/sip/pyqt6.nix
@@ -0,0 +1,42 @@
+{ sip, fetchPypi, ply }:
+
+# separate sip package for pyqt6-builder
+# to avoid rebuild of pyqt5
+
+(sip.overridePythonAttrs (old: rec {
+  pname = "sip-pyqt6";
+  version = "6.6.2";
+
+  src = fetchPypi {
+    pname = "sip";
+    inherit version;
+    sha256 = "sha256-Dj76wcXf2OUlrlcUCSffJpk+E/WLidFXfDFPQQW/2Q0=";
+  };
+
+  # sip 6.5.1 -> 6.6.2
+  propagatedBuildInputs = old.propagatedBuildInputs ++ [ ply ];
+
+  patches = old.patches ++ [
+    # cosmetic
+    ./fix-unbuffer-make-output.patch
+    ./feat-print-configure-summary.patch
+    # debug helper
+    ./debug-dump-generated-files.patch
+    # build faster
+    # example use: pkgs/development/python-modules/pyqt/6.nix
+    # upstream issue https://www.riverbankcomputing.com/pipermail/pyqt/2022-June/044717.html
+    ./feat-parallel-configure.patch
+    ./abi_version.py-raise-exceptions-from.patch
+    ./debug-wip.patch
+    ./fix-UserException-text.patch
+  ];
+
+  # fix: support absolute filepath in name argument
+  # upstream issue https://www.riverbankcomputing.com/pipermail/pyqt/2022-June/044700.html
+  # required to build pyqt6
+  postPatch = ''
+    sed -i -E \
+      's/(prefix_dir) \+ ([a-z_.]+)/os.path.join(\1, \2)/g' \
+      sipbuild/distinfo/distinfo.py
+  '';
+}))
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index daa022b1308a..93cf960d6f0e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9782,6 +9782,8 @@ in {
 
   sip = callPackage ../development/python-modules/sip { };
 
+  sip-pyqt6 = callPackage ../development/python-modules/sip/pyqt6.nix { };
+
   sip_4 = callPackage ../development/python-modules/sip/4.x.nix { };
 
   six = callPackage ../development/python-modules/six { };
