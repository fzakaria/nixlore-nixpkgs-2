From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixpkgs manual, doc Python: move Reference to top section
Date: Fri, 04 Aug 2023 13:10:47 +0000
Message-ID: <247117.patch.eef13225865d@nixpkgs.nixlore.dev>
In-Reply-To: <247117@nixpkgs.nixlore.dev>
References: <247117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247117/commits/eef13225865d7704a2b79b97badc682fde75900f
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/246234.
---
 doc/languages-frameworks/python.section.md | 2290 ++++++++++----------
 1 file changed, 1145 insertions(+), 1145 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 8e8e3dd59622..78b3559ac014 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1,1504 +1,1504 @@
 # Python {#python}
 
-## User Guide {#user-guide}
+## Reference {#reference}
 
-### Using Python {#using-python}
+### Interpreters {#interpreters}
 
-#### Overview {#overview}
+| Package    | Aliases         | Interpreter |
+|------------|-----------------|-------------|
+| python27   | python2, python | CPython 2.7 |
+| python38   |                 | CPython 3.8 |
+| python39   |                 | CPython 3.9 |
+| python310  | python3         | CPython 3.10 |
+| python311  |                 | CPython 3.11 |
+| python312  |                 | CPython 3.12 |
+| pypy27     | pypy2, pypy     | PyPy2.7 |
+| pypy39     | pypy3           | PyPy 3.9 |
 
-Several versions of the Python interpreter are available on Nix, as well as a
-high amount of packages. The attribute `python3` refers to the default
-interpreter, which is currently CPython 3.10. The attribute `python` refers to
-CPython 2.7 for backwards-compatibility. It is also possible to refer to
-specific versions, e.g. `python311` refers to CPython 3.11, and `pypy` refers to
-the default PyPy interpreter.
+The Nix expressions for the interpreters can be found in
+`pkgs/development/interpreters/python`.
 
-Python is used a lot, and in different ways. This affects also how it is
-packaged. In the case of Python on Nix, an important distinction is made between
-whether the package is considered primarily an application, or whether it should
-be used as a library, i.e., of primary interest are the modules in
-`site-packages` that should be importable.
+All packages depending on any Python interpreter get appended
+`out/{python.sitePackages}` to `$PYTHONPATH` if such directory
+exists.
 
-In the Nixpkgs tree Python applications can be found throughout, depending on
-what they do, and are called from the main package set. Python libraries,
-however, are in separate sets, with one set per interpreter version.
+#### Missing `tkinter` module standard library {#missing-tkinter-module-standard-library}
 
-The interpreters have several common attributes. One of these attributes is
-`pkgs`, which is a package set of Python libraries for this specific
-interpreter. E.g., the `toolz` package corresponding to the default interpreter
-is `python.pkgs.toolz`, and the CPython 3.11 version is `python311.pkgs.toolz`.
-The main package set contains aliases to these package sets, e.g.
-`pythonPackages` refers to `python.pkgs` and `python311Packages` to
-`python311.pkgs`.
+To reduce closure size the `Tkinter`/`tkinter` is available as a separate package, `pythonPackages.tkinter`.
 
-#### Installing Python and packages {#installing-python-and-packages}
+#### Attributes on interpreters packages {#attributes-on-interpreters-packages}
 
-The Nix and NixOS manuals explain how packages are generally installed. In the
-case of Python and Nix, it is important to make a distinction between whether the
-package is considered an application or a library.
+Each interpreter has the following attributes:
 
-Applications on Nix are typically installed into your user profile imperatively
-using `nix-env -i`, and on NixOS declaratively by adding the package name to
-`environment.systemPackages` in `/etc/nixos/configuration.nix`. Dependencies
-such as libraries are automatically installed and should not be installed
-explicitly.
+- `libPrefix`. Name of the folder in `${python}/lib/` for corresponding interpreter.
+- `interpreter`. Alias for `${python}/bin/${executable}`.
+- `buildEnv`. Function to build python interpreter environments with extra packages bundled together. See section *python.buildEnv function* for usage and documentation.
+- `withPackages`. Simpler interface to `buildEnv`. See section *python.withPackages function* for usage and documentation.
+- `sitePackages`. Alias for `lib/${libPrefix}/site-packages`.
+- `executable`. Name of the interpreter executable, e.g. `python3.10`.
+- `pkgs`. Set of Python packages for that specific interpreter. The package set can be modified by overriding the interpreter and passing `packageOverrides`.
 
-The same goes for Python applications. Python applications can be installed in
-your profile, and will be wrapped to find their exact library dependencies,
-without impacting other applications or polluting your user environment.
+### Building packages and applications {#building-packages-and-applications}
 
-But Python libraries you would like to use for development cannot be installed,
-at least not individually, because they won't be able to find each other
-resulting in import errors. Instead, it is possible to create an environment
-with `python.buildEnv` or `python.withPackages` where the interpreter and other
-executables are wrapped to be able to find each other and all of the modules.
+Python libraries and applications that use `setuptools` or
+`distutils` are typically built with respectively the `buildPythonPackage` and
+`buildPythonApplication` functions. These two functions also support installing a `wheel`.
 
-In the following examples we will start by creating a simple, ad-hoc environment
-with a nix-shell that has `numpy` and `toolz` in Python 3.11; then we will create
-a re-usable environment in a single-file Python script; then we will create a
-full Python environment for development with this same environment.
+All Python packages reside in `pkgs/top-level/python-packages.nix` and all
+applications elsewhere. In case a package is used as both a library and an
+application, then the package should be in `pkgs/top-level/python-packages.nix`
+since only those packages are made available for all interpreter versions. The
+preferred location for library expressions is in
+`pkgs/development/python-modules`. It is important that these packages are
+called from `pkgs/top-level/python-packages.nix` and not elsewhere, to guarantee
+the right version of the package is built.
 
-Philosophically, this should be familiar to users who are used to a `venv` style
-of development: individual projects create their own Python environments without
-impacting the global environment or each other.
+Based on the packages defined in `pkgs/top-level/python-packages.nix` an
+attribute set is created for each available Python interpreter. The available
+sets are
 
-#### Ad-hoc temporary Python environment with `nix-shell` {#ad-hoc-temporary-python-environment-with-nix-shell}
+* `pkgs.python27Packages`
+* `pkgs.python3Packages`
+* `pkgs.python38Packages`
+* `pkgs.python39Packages`
+* `pkgs.python310Packages`
+* `pkgs.python311Packages`
+* `pkgs.pypyPackages`
 
-The simplest way to start playing with the way nix wraps and sets up Python
-environments is with `nix-shell` at the cmdline. These environments create a
-temporary shell session with a Python and a *precise* list of packages (plus
-their runtime dependencies), with no other Python packages in the Python
-interpreter's scope.
+and the aliases
 
-To create a Python 3.11 session with `numpy` and `toolz` available, run:
+* `pkgs.python2Packages` pointing to `pkgs.python27Packages`
+* `pkgs.python3Packages` pointing to `pkgs.python310Packages`
+* `pkgs.pythonPackages` pointing to `pkgs.python2Packages`
 
-```sh
-$ nix-shell -p 'python311.withPackages(ps: with ps; [ numpy toolz ])'
-```
+#### `buildPythonPackage` function {#buildpythonpackage-function}
 
-By default `nix-shell` will start a `bash` session with this interpreter in our
-`PATH`, so if we then run:
+The `buildPythonPackage` function is implemented in
+`pkgs/development/interpreters/python/mk-python-derivation.nix`
+using setup hooks.
 
-```Python console
-[nix-shell:~/src/nixpkgs]$ python3
-Python 3.11.3 (main, Apr  4 2023, 22:36:41) [GCC 12.2.0] on linux
-Type "help", "copyright", "credits" or "license" for more information.
->>> import numpy; import toolz
-```
+The following is an example:
 
-Note that no other modules are in scope, even if they were imperatively
-installed into our user environment as a dependency of a Python application:
+```nix
+{ lib
+, buildPythonPackage
+, fetchPypi
 
-```Python console
->>> import requests
-Traceback (most recent call last):
-  File "<stdin>", line 1, in <module>
-ModuleNotFoundError: No module named 'requests'
-```
+# build-system
+, setuptools-scm
 
-We can add as many additional modules onto the `nix-shell` as we need, and we
-will still get 1 wrapped Python interpreter. We can start the interpreter
-directly like so:
+# dependencies
+, attrs
+, pluggy
+, py
+, setuptools
+, six
 
-```sh
-$ nix-shell -p "python311.withPackages (ps: with ps; [ numpy toolz requests ])" --run python3
-this derivation will be built:
-  /nix/store/r19yf5qgfiakqlhkgjahbg3zg79549n4-python3-3.11.2-env.drv
-building '/nix/store/r19yf5qgfiakqlhkgjahbg3zg79549n4-python3-3.11.2-env.drv'...
-created 273 symlinks in user environment
-Python 3.11.2 (main, Feb  7 2023, 13:52:42) [GCC 12.2.0] on linux
-Type "help", "copyright", "credits" or "license" for more information.
->>> import requests
->>>
-```
+# tests
+, hypothesis
+ }:
 
-Notice that this time it built a new Python environment, which now includes
-`requests`. Building an environment just creates wrapper scripts that expose the
-selected dependencies to the interpreter while re-using the actual modules. This
-means if any other env has installed `requests` or `numpy` in a different
-context, we don't need to recompile them -- we just recompile the wrapper script
-that sets up an interpreter pointing to them. This matters much more for "big"
-modules like `pytorch` or `tensorflow`.
+buildPythonPackage rec {
+  pname = "pytest";
+  version = "3.3.1";
+  format = "setuptools";
 
-Module names usually match their names on [pypi.org](https://pypi.org/), but
-you can use the [Nixpkgs search website](https://nixos.org/nixos/packages.html)
-to find them as well (along with non-python packages).
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-z4Q23FnYaVNG/NOrKW3kZCXsqwDWQJbOvnn7Ueyy65M=";
+  };
 
-At this point we can create throwaway experimental Python environments with
-arbitrary dependencies. This is a good way to get a feel for how the Python
-interpreter and dependencies work in Nix and NixOS, but to do some actual
-development, we'll want to make it a bit more persistent.
+  postPatch = ''
+    # don't test bash builtins
+    rm testing/test_argcomplete.py
+  '';
 
-##### Running Python scripts and using `nix-shell` as shebang {#running-python-scripts-and-using-nix-shell-as-shebang}
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
 
-Sometimes, we have a script whose header looks like this:
+  propagatedBuildInputs = [
+    attrs
+    py
+    setuptools
+    six
+    pluggy
+  ];
 
-```python
-#!/usr/bin/env python3
-import numpy as np
-a = np.array([1,2])
-b = np.array([3,4])
-print(f"The dot product of {a} and {b} is: {np.dot(a, b)}")
+  nativeCheckInputs = [
+    hypothesis
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/pytest-dev/pytest/releases/tag/${version}";
+    description = "Framework for writing tests";
+    homepage = "https://github.com/pytest-dev/pytest";
+    license = licenses.mit;
+    maintainers = with maintainers; [ domenkozar lovek323 madjar lsix ];
+  };
+}
 ```
 
-Executing this script requires a `python3` that has `numpy`. Using what we learned
-in the previous section, we could startup a shell and just run it like so:
+The `buildPythonPackage` mainly does four things:
 
-```ShellSession
-$ nix-shell -p 'python311.withPackages (ps: with ps; [ numpy ])' --run 'python3 foo.py'
-The dot product of [1 2] and [3 4] is: 11
-```
+* In the `buildPhase`, it calls `${python.pythonForBuild.interpreter} setup.py bdist_wheel` to
+  build a wheel binary zipfile.
+* In the `installPhase`, it installs the wheel file using `pip install *.whl`.
+* In the `postFixup` phase, the `wrapPythonPrograms` bash function is called to
+  wrap all programs in the `$out/bin/*` directory to include `$PATH`
+  environment variable and add dependent libraries to script's `sys.path`.
+* In the `installCheck` phase, `${python.interpreter} setup.py test` is run.
 
-But if we maintain the script ourselves, and if there are more dependencies, it
-may be nice to encode those dependencies in source to make the script re-usable
-without that bit of knowledge. That can be done by using `nix-shell` as a
-[shebang](https://en.wikipedia.org/wiki/Shebang_(Unix)), like so:
+By default tests are run because `doCheck = true`. Test dependencies, like
+e.g. the test runner, should be added to `nativeCheckInputs`.
 
-```python
-#!/usr/bin/env nix-shell
-#!nix-shell -i python3 -p "python3.withPackages(ps: [ ps.numpy ])"
-import numpy as np
-a = np.array([1,2])
-b = np.array([3,4])
-print(f"The dot product of {a} and {b} is: {np.dot(a, b)}")
-```
+By default `meta.platforms` is set to the same value
+as the interpreter unless overridden otherwise.
 
-Then we simply execute it, without requiring any environment setup at all!
+##### `buildPythonPackage` parameters {#buildpythonpackage-parameters}
 
-```sh
-$ ./foo.py
-The dot product of [1 2] and [3 4] is: 11
-```
+All parameters from `stdenv.mkDerivation` function are still supported. The
+following are specific to `buildPythonPackage`:
 
-If the dependencies are not available on the host where `foo.py` is executed, it
-will build or download them from a Nix binary cache prior to starting up, prior
-that it is executed on a machine with a multi-user nix installation.
-
-This provides a way to ship a self bootstrapping Python script, akin to a
-statically linked binary, where it can be run on any machine (provided nix is
-installed) without having to assume that `numpy` is installed globally on the
-system.
-
-By default it is pulling the import checkout of Nixpkgs itself from our nix
-channel, which is nice as it cache aligns with our other package builds, but we
-can make it fully reproducible by pinning the `nixpkgs` import:
-
-```python
-#!/usr/bin/env nix-shell
-#!nix-shell -i python3 -p "python3.withPackages (ps: [ ps.numpy ])"
-#!nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/e51209796c4262bfb8908e3d6d72302fe4e96f5f.tar.gz
-import numpy as np
-a = np.array([1,2])
-b = np.array([3,4])
-print(f"The dot product of {a} and {b} is: {np.dot(a, b)}")
-```
-
-This will execute with the exact same versions of Python 3.10, numpy, and system
-dependencies a year from now as it does today, because it will always use
-exactly git commit `e51209796c4262bfb8908e3d6d72302fe4e96f5f` of Nixpkgs for all
-of the package versions.
+* `catchConflicts ? true`: If `true`, abort package build if a package name
+  appears more than once in dependency tree. Default is `true`.
+* `disabled ? false`: If `true`, package is not built for the particular Python
+  interpreter version.
+* `dontWrapPythonPrograms ? false`: Skip wrapping of Python programs.
+* `permitUserSite ? false`: Skip setting the `PYTHONNOUSERSITE` environment
+  variable in wrapped programs.
+* `format ? "setuptools"`: Format of the source. Valid options are
+  `"setuptools"`, `"pyproject"`, `"flit"`, `"wheel"`, and `"other"`.
+  `"setuptools"` is for when the source has a `setup.py` and `setuptools` is
+  used to build a wheel, `flit`, in case `flit` should be used to build a wheel,
+  and `wheel` in case a wheel is provided. Use `other` when a custom
+  `buildPhase` and/or `installPhase` is needed.
+* `makeWrapperArgs ? []`: A list of strings. Arguments to be passed to
+  `makeWrapper`, which wraps generated binaries. By default, the arguments to
+  `makeWrapper` set `PATH` and `PYTHONPATH` environment variables before calling
+  the binary. Additional arguments here can allow a developer to set environment
+  variables which will be available when the binary is run. For example,
+  `makeWrapperArgs = ["--set FOO BAR" "--set BAZ QUX"]`.
+* `namePrefix`: Prepends text to `${name}` parameter. In case of libraries, this
+  defaults to `"python3.8-"` for Python 3.8, etc., and in case of applications to `""`.
+* `pipInstallFlags ? []`: A list of strings. Arguments to be passed to `pip
+  install`. To pass options to `python setup.py install`, use
+  `--install-option`. E.g., `pipInstallFlags=["--install-option='--cpp_implementation'"]`.
+* `pipBuildFlags ? []`: A list of strings. Arguments to be passed to `pip wheel`.
+* `pypaBuildFlags ? []`: A list of strings. Arguments to be passed to `python -m build --wheel`.
+* `pythonPath ? []`: List of packages to be added into `$PYTHONPATH`. Packages
+  in `pythonPath` are not propagated (contrary to `propagatedBuildInputs`).
+* `preShellHook`: Hook to execute commands before `shellHook`.
+* `postShellHook`: Hook to execute commands after `shellHook`.
+* `removeBinByteCode ? true`: Remove bytecode from `/bin`. Bytecode is only
+  created when the filenames end with `.py`.
+* `setupPyGlobalFlags ? []`: List of flags passed to `setup.py` command.
+* `setupPyBuildFlags ? []`: List of flags passed to `setup.py build_ext` command.
 
-This is also a great way to ensure the script executes identically on different
-servers.
+The `stdenv.mkDerivation` function accepts various parameters for describing
+build inputs (see "Specifying dependencies"). The following are of special
+interest for Python packages, either because these are primarily used, or
+because their behaviour is different:
 
-##### Load environment from `.nix` expression {#load-environment-from-.nix-expression}
+* `nativeBuildInputs ? []`: Build-time only dependencies. Typically executables
+  as well as the items listed in `setup_requires`.
+* `buildInputs ? []`: Build and/or run-time dependencies that need to be
+  compiled for the host machine. Typically non-Python libraries which are being
+  linked.
+* `nativeCheckInputs ? []`: Dependencies needed for running the `checkPhase`. These
+  are added to `nativeBuildInputs` when `doCheck = true`. Items listed in
+  `tests_require` go here.
+* `propagatedBuildInputs ? []`: Aside from propagating dependencies,
+  `buildPythonPackage` also injects code into and wraps executables with the
+  paths included in this list. Items listed in `install_requires` go here.
 
-We've now seen how to create an ad-hoc temporary shell session, and how to
-create a single script with Python dependencies, but in the course of normal
-development we're usually working in an entire package repository.
+##### Overriding Python packages {#overriding-python-packages}
 
-As explained in the Nix manual, `nix-shell` can also load an expression from a
-`.nix` file. Say we want to have Python 3.11, `numpy` and `toolz`, like before,
-in an environment. We can add a `shell.nix` file describing our dependencies:
+The `buildPythonPackage` function has a `overridePythonAttrs` method that can be
+used to override the package. In the following example we create an environment
+where we have the `blaze` package using an older version of `pandas`. We
+override first the Python interpreter and pass `packageOverrides` which contains
+the overrides for packages in the package set.
 
 ```nix
 with import <nixpkgs> {};
-(python311.withPackages (ps: with ps; [
-  numpy
-  toolz
-])).env
-```
 
-And then at the command line, just typing `nix-shell` produces the same
-environment as before. In a normal project, we'll likely have many more
-dependencies; this can provide a way for developers to share the environments
-with each other and with CI builders.
-
-What's happening here?
+(let
+  python = let
+    packageOverrides = self: super: {
+      pandas = super.pandas.overridePythonAttrs(old: rec {
+        version = "0.19.1";
+        src =  fetchPypi {
+          pname = "pandas";
+          inherit version;
+          hash = "sha256-JQn+rtpy/OA2deLszSKEuxyttqBzcAil50H+JDHUdCE=";
+        };
+      });
+    };
+  in pkgs.python3.override {inherit packageOverrides; self = python;};
 
-1. We begin with importing the Nix Packages collections. `import <nixpkgs>`
-   imports the `<nixpkgs>` function, `{}` calls it and the `with` statement
-   brings all attributes of `nixpkgs` in the local scope. These attributes form
-   the main package set.
-2. Then we create a Python 3.11 environment with the `withPackages` function, as before.
-3. The `withPackages` function expects us to provide a function as an argument
-   that takes the set of all Python packages and returns a list of packages to
-   include in the environment. Here, we select the packages `numpy` and `toolz`
-   from the package set.
+in python.withPackages(ps: [ ps.blaze ])).env
+```
 
-To combine this with `mkShell` you can:
+The next example shows a non trivial overriding of the `blas` implementation to
+be used through out all of the Python package set:
 
 ```nix
-with import <nixpkgs> {};
-let
-  pythonEnv = python311.withPackages (ps: [
-    ps.numpy
-    ps.toolz
-  ]);
-in mkShell {
-  packages = [
-    pythonEnv
-
-    black
-    mypy
-
-    libffi
-    openssl
-  ];
-}
+python3MyBlas = pkgs.python3.override {
+  packageOverrides = self: super: {
+    # We need toPythonModule for the package set to evaluate this
+    blas = super.toPythonModule(super.pkgs.blas.override {
+      blasProvider = super.pkgs.mkl;
+    });
+    lapack = super.toPythonModule(super.pkgs.lapack.override {
+      lapackProvider = super.pkgs.mkl;
+    });
+  };
+};
 ```
 
-This will create a unified environment that has not just our Python interpreter
-and its Python dependencies, but also tools like `black` or `mypy` and libraries
-like `libffi` the `openssl` in scope. This is generic and can span any number of
-tools or languages across the Nixpkgs ecosystem.
+This is particularly useful for numpy and scipy users who want to gain speed with other blas implementations.
+Note that using simply `scipy = super.scipy.override { blas = super.pkgs.mkl; };` will likely result in
+compilation issues, because scipy dependencies need to use the same blas implementation as well.
 
-##### Installing environments globally on the system {#installing-environments-globally-on-the-system}
+#### `buildPythonApplication` function {#buildpythonapplication-function}
 
-Up to now, we've been creating environments scoped to an ad-hoc shell session,
-or a single script, or a single project. This is generally advisable, as it
-avoids pollution across contexts.
+The `buildPythonApplication` function is practically the same as
+`buildPythonPackage`. The main purpose of this function is to build a Python
+package where one is interested only in the executables, and not importable
+modules. For that reason, when adding this package to a `python.buildEnv`, the
+modules won't be made available.
 
-However, sometimes we know we will often want a Python with some basic packages,
-and want this available without having to enter into a shell or build context.
-This can be useful to have things like vim/emacs editors and plugins or shell
-tools "just work" without having to set them up, or when running other software
-that expects packages to be installed globally.
+Another difference is that `buildPythonPackage` by default prefixes the names of
+the packages with the version of the interpreter. Because this is irrelevant for
+applications, the prefix is omitted.
 
-To create your own custom environment, create a file in `~/.config/nixpkgs/overlays/`
-that looks like this:
+When packaging a Python application with `buildPythonApplication`, it should be
+called with `callPackage` and passed `python` or `pythonPackages` (possibly
+specifying an interpreter version), like this:
 
 ```nix
-# ~/.config/nixpkgs/overlays/myEnv.nix
-self: super: {
-  myEnv = super.buildEnv {
-    name = "myEnv";
-    paths = [
-      # A Python 3 interpreter with some packages
-      (self.python3.withPackages (
-        ps: with ps; [
-          pyflakes
-          pytest
-          black
-        ]
-      ))
+{ lib
+, python3
+, fetchPypi
+}:
 
-      # Some other packages we'd like as part of this env
-      self.mypy
-      self.black
-      self.ripgrep
-      self.tmux
-    ];
+python3.pkgs.buildPythonApplication rec {
+  pname = "luigi";
+  version = "2.7.9";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash  = "sha256-Pe229rT0aHwA98s+nTHQMEFKZPo/yw6sot8MivFDvAw=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    tornado
+    python-daemon
+  ];
+
+  meta = with lib; {
+    ...
   };
 }
 ```
 
-You can then build and install this to your profile with:
+This is then added to `all-packages.nix` just as any other application would be.
 
-```sh
-nix-env -iA myEnv
+```nix
+luigi = callPackage ../applications/networking/cluster/luigi { };
 ```
 
-One limitation of this is that you can only have 1 Python env installed
-globally, since they conflict on the `python` to load out of your `PATH`.
+Since the package is an application, a consumer doesn't need to care about
+Python versions or modules, which is why they don't go in `pythonPackages`.
 
-If you get a conflict or prefer to keep the setup clean, you can have `nix-env`
-atomically *uninstall* all other imperatively installed packages and replace
-your profile with just `myEnv` by using the `--replace` flag.
+#### `toPythonApplication` function {#topythonapplication-function}
 
-##### Environment defined in `/etc/nixos/configuration.nix` {#environment-defined-in-etcnixosconfiguration.nix}
+A distinction is made between applications and libraries, however, sometimes a
+package is used as both. In this case the package is added as a library to
+`python-packages.nix` and as an application to `all-packages.nix`. To reduce
+duplication the `toPythonApplication` can be used to convert a library to an
+application.
 
-For the sake of completeness, here's how to install the environment system-wide
-on NixOS.
+The Nix expression shall use `buildPythonPackage` and be called from
+`python-packages.nix`. A reference shall be created from `all-packages.nix` to
+the attribute in `python-packages.nix`, and the `toPythonApplication` shall be
+applied to the reference:
 
 ```nix
-{ # ...
+youtube-dl = with pythonPackages; toPythonApplication youtube-dl;
+```
 
-  environment.systemPackages = with pkgs; [
-    (python310.withPackages(ps: with ps; [ numpy toolz ]))
-  ];
-}
-```
+#### `toPythonModule` function {#topythonmodule-function}
 
-### Developing with Python {#developing-with-python}
+In some cases, such as bindings, a package is created using
+`stdenv.mkDerivation` and added as attribute in `all-packages.nix`. The Python
+bindings should be made available from `python-packages.nix`. The
+`toPythonModule` function takes a derivation and makes certain Python-specific
+modifications.
 
-Above, we were mostly just focused on use cases and what to do to get started
-creating working Python environments in nix.
+```nix
+opencv = toPythonModule (pkgs.opencv.override {
+  enablePython = true;
+  pythonPackages = self;
+});
+```
 
-Now that you know the basics to be up and running, it is time to take a step
-back and take a deeper look at how Python packages are packaged on Nix. Then,
-we will look at how you can use development mode with your code.
+Do pay attention to passing in the right Python version!
 
-#### Python library packages in Nixpkgs {#python-library-packages-in-nixpkgs}
+#### `python.buildEnv` function {#python.buildenv-function}
 
-With Nix all packages are built by functions. The main function in Nix for
-building Python libraries is `buildPythonPackage`. Let's see how we can build the
-`toolz` package.
+Python environments can be created using the low-level `pkgs.buildEnv` function.
+This example shows how to create an environment that has the Pyramid Web Framework.
+Saving the following as `default.nix`
 
 ```nix
-{ lib
-, buildPythonPackage
-, fetchPypi
-}:
+with import <nixpkgs> {};
 
-buildPythonPackage rec {
-  pname = "toolz";
-  version = "0.10.0";
-  format = "setuptools";
+python.buildEnv.override {
+  extraLibs = [ pythonPackages.pyramid ];
+  ignoreCollisions = true;
+}
+```
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-CP3V73yWSArRHBLUct4hrNMjWZlvaaUlkpm1QP66RWA=";
-  };
+and running `nix-build` will create
 
-  # has no tests
-  doCheck = false;
+```
+/nix/store/cf1xhjwzmdki7fasgr4kz6di72ykicl5-python-2.7.8-env
+```
 
-  pythonImportsCheck = [
-    "toolz.itertoolz"
-    "toolz.functoolz"
-    "toolz.dicttoolz"
-  ];
+with wrapped binaries in `bin/`.
 
-  meta = with lib; {
-    changelog = "https://github.com/pytoolz/toolz/releases/tag/${version}";
-    homepage = "https://github.com/pytoolz/toolz";
-    description = "List processing tools and functional utilities";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ fridh ];
-  };
-}
+You can also use the `env` attribute to create local environments with needed
+packages installed. This is somewhat comparable to `virtualenv`. For example,
+running `nix-shell` with the following `shell.nix`
+
+```nix
+with import <nixpkgs> {};
+
+(python3.buildEnv.override {
+  extraLibs = with python3Packages; [
+    numpy
+    requests
+  ];
+}).env
 ```
 
-What happens here? The function `buildPythonPackage` is called and as argument
-it accepts a set. In this case the set is a recursive set, `rec`. One of the
-arguments is the name of the package, which consists of a basename (generally
-following the name on PyPi) and a version. Another argument, `src` specifies the
-source, which in this case is fetched from PyPI using the helper function
-`fetchPypi`. The argument `doCheck` is used to set whether tests should be run
-when building the package. Since there are no tests, we rely on `pythonImportsCheck`
-to test whether the package can be imported. Furthermore, we specify some meta
-information. The output of the function is a derivation.
+will drop you into a shell where Python will have the
+specified packages in its path.
 
-An expression for `toolz` can be found in the Nixpkgs repository. As explained
-in the introduction of this Python section, a derivation of `toolz` is available
-for each interpreter version, e.g. `python311.pkgs.toolz` refers to the `toolz`
-derivation corresponding to the CPython 3.11 interpreter.
+##### `python.buildEnv` arguments {#python.buildenv-arguments}
 
-The above example works when you're directly working on
-`pkgs/top-level/python-packages.nix` in the Nixpkgs repository. Often though,
-you will want to test a Nix expression outside of the Nixpkgs tree.
 
-The following expression creates a derivation for the `toolz` package,
-and adds it along with a `numpy` package to a Python environment.
+* `extraLibs`: List of packages installed inside the environment.
+* `postBuild`: Shell command executed after the build of environment.
+* `ignoreCollisions`: Ignore file collisions inside the environment (default is `false`).
+* `permitUserSite`: Skip setting the `PYTHONNOUSERSITE` environment variable in
+  wrapped binaries in the environment.
+
+#### `python.withPackages` function {#python.withpackages-function}
+
+The `python.withPackages` function provides a simpler interface to the `python.buildEnv` functionality.
+It takes a function as an argument that is passed the set of python packages and returns the list
+of the packages to be included in the environment. Using the `withPackages` function, the previous
+example for the Pyramid Web Framework environment can be written like this:
 
 ```nix
 with import <nixpkgs> {};
 
-( let
-    my_toolz = python311.pkgs.buildPythonPackage rec {
-      pname = "toolz";
-      version = "0.10.0";
-      format = "setuptools";
-
-      src = fetchPypi {
-        inherit pname version;
-        hash = "sha256-CP3V73yWSArRHBLUct4hrNMjWZlvaaUlkpm1QP66RWA=";
-      };
+python.withPackages (ps: [ ps.pyramid ])
+```
 
-      # has no tests
-      doCheck = false;
+`withPackages` passes the correct package set for the specific interpreter
+version as an argument to the function. In the above example, `ps` equals
+`pythonPackages`. But you can also easily switch to using python3:
 
-      meta = {
-        homepage = "https://github.com/pytoolz/toolz/";
-        description = "List processing tools and functional utilities";
-        # [...]
-      };
-    };
+```nix
+with import <nixpkgs> {};
 
-  in python311.withPackages (ps: with ps; [
-    numpy
-    my_toolz
-  ])
-).env
+python3.withPackages (ps: [ ps.pyramid ])
 ```
 
-Executing `nix-shell` will result in an environment in which you can use
-Python 3.11 and the `toolz` package. As you can see we had to explicitly mention
-for which Python version we want to build a package.
+Now, `ps` is set to `python3Packages`, matching the version of the interpreter.
 
-So, what did we do here? Well, we took the Nix expression that we used earlier
-to build a Python environment, and said that we wanted to include our own
-version of `toolz`, named `my_toolz`. To introduce our own package in the scope
-of `withPackages` we used a `let` expression. You can see that we used
-`ps.numpy` to select numpy from the nixpkgs package set (`ps`). We did not take
-`toolz` from the Nixpkgs package set this time, but instead took our own version
-that we introduced with the `let` expression.
+As `python.withPackages` simply uses `python.buildEnv` under the hood, it also
+supports the `env` attribute. The `shell.nix` file from the previous section can
+thus be also written like this:
 
-#### Handling dependencies {#handling-dependencies}
+```nix
+with import <nixpkgs> {};
 
-Our example, `toolz`, does not have any dependencies on other Python packages or
-system libraries. According to the manual, `buildPythonPackage` uses the
-arguments `buildInputs` and `propagatedBuildInputs` to specify dependencies. If
-something is exclusively a build-time dependency, then the dependency should be
-included in `buildInputs`, but if it is (also) a runtime dependency, then it
-should be added to `propagatedBuildInputs`. Test dependencies are considered
-build-time dependencies and passed to `nativeCheckInputs`.
+(python3.withPackages (ps: with ps; [
+  numpy
+  requests
+])).env
+```
 
-The following example shows which arguments are given to `buildPythonPackage` in
-order to build [`datashape`](https://github.com/blaze/datashape).
+In contrast to `python.buildEnv`, `python.withPackages` does not support the
+more advanced options such as `ignoreCollisions = true` or `postBuild`. If you
+need them, you have to use `python.buildEnv`.
 
-```nix
-{ lib
-, buildPythonPackage
-, fetchPypi
+Python 2 namespace packages may provide `__init__.py` that collide. In that case
+`python.buildEnv` should be used with `ignoreCollisions = true`.
 
-# dependencies
-, numpy, multipledispatch, python-dateutil
+#### Setup hooks {#setup-hooks}
 
-# tests
-, pytest
-}:
+The following are setup hooks specifically for Python packages. Most of these
+are used in `buildPythonPackage`.
 
-buildPythonPackage rec {
-  pname = "datashape";
-  version = "0.4.7";
-  format = "setuptools";
+- `eggUnpackhook` to move an egg to the correct folder so it can be installed
+  with the `eggInstallHook`
+- `eggBuildHook` to skip building for eggs.
+- `eggInstallHook` to install eggs.
+- `flitBuildHook` to build a wheel using `flit`.
+- `pipBuildHook` to build a wheel using `pip` and PEP 517. Note a build system
+  (e.g. `setuptools` or `flit`) should still be added as `nativeBuildInput`.
+- `pypaBuildHook` to build a wheel using
+  [`pypa/build`](https://pypa-build.readthedocs.io/en/latest/index.html) and
+  PEP 517/518. Note a build system (e.g. `setuptools` or `flit`) should still
+  be added as `nativeBuildInput`.
+- `pipInstallHook` to install wheels.
+- `pytestCheckHook` to run tests with `pytest`. See [example usage](#using-pytestcheckhook).
+- `pythonCatchConflictsHook` to check whether a Python package is not already existing.
+- `pythonImportsCheckHook` to check whether importing the listed modules works.
+- `pythonRelaxDepsHook` will relax Python dependencies restrictions for the package.
+  See [example usage](#using-pythonrelaxdepshook).
+- `pythonRemoveBinBytecode` to remove bytecode from the `/bin` folder.
+- `setuptoolsBuildHook` to build a wheel using `setuptools`.
+- `setuptoolsCheckHook` to run tests with `python setup.py test`.
+- `sphinxHook` to build documentation and manpages using Sphinx.
+- `venvShellHook` to source a Python 3 `venv` at the `venvDir` location. A
+  `venv` is created if it does not yet exist. `postVenvCreation` can be used to
+  to run commands only after venv is first created.
+- `wheelUnpackHook` to move a wheel to the correct folder so it can be installed
+  with the `pipInstallHook`.
+- `unittestCheckHook` will run tests with `python -m unittest discover`. See [example usage](#using-unittestcheckhook).
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-FLLvdm1MllKrgTGC6Gb0k0deZeVYvtCCLji/B7uhong=";
-  };
+### Development mode {#development-mode}
 
-  propagatedBuildInputs = [
-    multipledispatch
-    numpy
-    python-dateutil
-  ];
+Development or editable mode is supported. To develop Python packages
+`buildPythonPackage` has additional logic inside `shellPhase` to run `pip
+install -e . --prefix $TMPDIR/`for the package.
 
-  nativeCheckInputs = [
-    pytest
-  ];
+Warning: `shellPhase` is executed only if `setup.py` exists.
 
-  meta = with lib; {
-    changelog = "https://github.com/blaze/datashape/releases/tag/${version}";
-    homepage = "https://github.com/ContinuumIO/datashape";
-    description = "A data description language";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ fridh ];
-  };
+Given a `default.nix`:
+
+```nix
+with import <nixpkgs> {};
+
+pythonPackages.buildPythonPackage {
+  name = "myproject";
+  buildInputs = with pythonPackages; [ pyramid ];
+
+  src = ./.;
 }
 ```
 
-We can see several runtime dependencies, `numpy`, `multipledispatch`, and
-`python-dateutil`. Furthermore, we have `nativeCheckInputs` with `pytest`.
-`pytest` is a test runner and is only used during the `checkPhase` and is
-therefore not added to `propagatedBuildInputs`.
+Running `nix-shell` with no arguments should give you the environment in which
+the package would be built with `nix-build`.
 
-In the previous case we had only dependencies on other Python packages to consider.
-Occasionally you have also system libraries to consider. E.g., `lxml` provides
-Python bindings to `libxml2` and `libxslt`. These libraries are only required
-when building the bindings and are therefore added as `buildInputs`.
+Shortcut to setup environments with C headers/libraries and Python packages:
 
-```nix
-{ lib
-, buildPythonPackage
-, fetchPypi
-, libxml2
-, libxslt
-}:
+```shell
+nix-shell -p pythonPackages.pyramid zlib libjpeg git
+```
 
-buildPythonPackage rec {
-  pname = "lxml";
-  version = "3.4.4";
-  format = "setuptools";
+Note: There is a boolean value `lib.inNixShell` set to `true` if nix-shell is invoked.
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-s9NiusRxFydHzaNRMjjxFcvWxfi45jGb9ql6eJJyQJk=";
-  };
+## User Guide {#user-guide}
 
-  buildInputs = [
-    libxml2
-    libxslt
-  ];
+### Using Python {#using-python}
 
-  meta = with lib; {
-    changelog = "https://github.com/lxml/lxml/releases/tag/lxml-${version}";
-    description = "Pythonic binding for the libxml2 and libxslt libraries";
-    homepage = "https://lxml.de";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ sjourdois ];
-  };
-}
-```
+#### Overview {#overview}
 
-In this example `lxml` and Nix are able to work out exactly where the relevant
-files of the dependencies are. This is not always the case.
+Several versions of the Python interpreter are available on Nix, as well as a
+high amount of packages. The attribute `python3` refers to the default
+interpreter, which is currently CPython 3.10. The attribute `python` refers to
+CPython 2.7 for backwards-compatibility. It is also possible to refer to
+specific versions, e.g. `python311` refers to CPython 3.11, and `pypy` refers to
+the default PyPy interpreter.
 
-The example below shows bindings to The Fastest Fourier Transform in the West,
-commonly known as FFTW. On Nix we have separate packages of FFTW for the
-different types of floats (`"single"`, `"double"`, `"long-double"`). The
-bindings need all three types, and therefore we add all three as `buildInputs`.
-The bindings don't expect to find each of them in a different folder, and
-therefore we have to set `LDFLAGS` and `CFLAGS`.
+Python is used a lot, and in different ways. This affects also how it is
+packaged. In the case of Python on Nix, an important distinction is made between
+whether the package is considered primarily an application, or whether it should
+be used as a library, i.e., of primary interest are the modules in
+`site-packages` that should be importable.
 
-```nix
-{ lib
-, buildPythonPackage
-, fetchPypi
+In the Nixpkgs tree Python applications can be found throughout, depending on
+what they do, and are called from the main package set. Python libraries,
+however, are in separate sets, with one set per interpreter version.
 
-# dependencies
-, fftw
-, fftwFloat
-, fftwLongDouble
-, numpy
-, scipy
-}:
+The interpreters have several common attributes. One of these attributes is
+`pkgs`, which is a package set of Python libraries for this specific
+interpreter. E.g., the `toolz` package corresponding to the default interpreter
+is `python.pkgs.toolz`, and the CPython 3.11 version is `python311.pkgs.toolz`.
+The main package set contains aliases to these package sets, e.g.
+`pythonPackages` refers to `python.pkgs` and `python311Packages` to
+`python311.pkgs`.
 
-buildPythonPackage rec {
-  pname = "pyFFTW";
-  version = "0.9.2";
-  format = "setuptools";
+#### Installing Python and packages {#installing-python-and-packages}
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-9ru2r6kwhUCaskiFoaPNuJCfCVoUL01J40byvRt4kHQ=";
-  };
+The Nix and NixOS manuals explain how packages are generally installed. In the
+case of Python and Nix, it is important to make a distinction between whether the
+package is considered an application or a library.
 
-  buildInputs = [
-    fftw
-    fftwFloat
-    fftwLongDouble
-  ];
+Applications on Nix are typically installed into your user profile imperatively
+using `nix-env -i`, and on NixOS declaratively by adding the package name to
+`environment.systemPackages` in `/etc/nixos/configuration.nix`. Dependencies
+such as libraries are automatically installed and should not be installed
+explicitly.
 
-  propagatedBuildInputs = [
-    numpy
-    scipy
-  ];
+The same goes for Python applications. Python applications can be installed in
+your profile, and will be wrapped to find their exact library dependencies,
+without impacting other applications or polluting your user environment.
 
-  preConfigure = ''
-    export LDFLAGS="-L${fftw.dev}/lib -L${fftwFloat.out}/lib -L${fftwLongDouble.out}/lib"
-    export CFLAGS="-I${fftw.dev}/include -I${fftwFloat.dev}/include -I${fftwLongDouble.dev}/include"
-  '';
+But Python libraries you would like to use for development cannot be installed,
+at least not individually, because they won't be able to find each other
+resulting in import errors. Instead, it is possible to create an environment
+with `python.buildEnv` or `python.withPackages` where the interpreter and other
+executables are wrapped to be able to find each other and all of the modules.
 
-  # Tests cannot import pyfftw. pyfftw works fine though.
-  doCheck = false;
+In the following examples we will start by creating a simple, ad-hoc environment
+with a nix-shell that has `numpy` and `toolz` in Python 3.11; then we will create
+a re-usable environment in a single-file Python script; then we will create a
+full Python environment for development with this same environment.
 
-  meta = with lib; {
-    changelog = "https://github.com/pyFFTW/pyFFTW/releases/tag/v${version}";
-    description = "A pythonic wrapper around FFTW, the FFT library, presenting a unified interface for all the supported transforms";
-    homepage = "http://hgomersall.github.com/pyFFTW";
-    license = with licenses; [ bsd2 bsd3 ];
-    maintainers = with maintainers; [ fridh ];
-  };
-}
+Philosophically, this should be familiar to users who are used to a `venv` style
+of development: individual projects create their own Python environments without
+impacting the global environment or each other.
+
+#### Ad-hoc temporary Python environment with `nix-shell` {#ad-hoc-temporary-python-environment-with-nix-shell}
+
+The simplest way to start playing with the way nix wraps and sets up Python
+environments is with `nix-shell` at the cmdline. These environments create a
+temporary shell session with a Python and a *precise* list of packages (plus
+their runtime dependencies), with no other Python packages in the Python
+interpreter's scope.
+
+To create a Python 3.11 session with `numpy` and `toolz` available, run:
+
+```sh
+$ nix-shell -p 'python311.withPackages(ps: with ps; [ numpy toolz ])'
 ```
 
-Note also the line `doCheck = false;`, we explicitly disabled running the test-suite.
+By default `nix-shell` will start a `bash` session with this interpreter in our
+`PATH`, so if we then run:
 
-#### Testing Python Packages {#testing-python-packages}
+```Python console
+[nix-shell:~/src/nixpkgs]$ python3
+Python 3.11.3 (main, Apr  4 2023, 22:36:41) [GCC 12.2.0] on linux
+Type "help", "copyright", "credits" or "license" for more information.
+>>> import numpy; import toolz
+```
 
-It is highly encouraged to have testing as part of the package build. This
-helps to avoid situations where the package was able to build and install,
-but is not usable at runtime. Currently, all packages will use the `test`
-command provided by the setup.py (i.e. `python setup.py test`). However,
-this is currently deprecated https://github.com/pypa/setuptools/pull/1878
-and your package should provide its own checkPhase.
+Note that no other modules are in scope, even if they were imperatively
+installed into our user environment as a dependency of a Python application:
 
-*NOTE:* The `checkPhase` for python maps to the `installCheckPhase` on a
-normal derivation. This is due to many python packages not behaving well
-to the pre-installed version of the package. Version info, and natively
-compiled extensions generally only exist in the install directory, and
-thus can cause issues when a test suite asserts on that behavior.
+```Python console
+>>> import requests
+Traceback (most recent call last):
+  File "<stdin>", line 1, in <module>
+ModuleNotFoundError: No module named 'requests'
+```
 
-*NOTE:* Tests should only be disabled if they don't agree with nix
-(e.g. external dependencies, network access, flakey tests), however,
-as many tests should be enabled as possible. Failing tests can still be
-a good indication that the package is not in a valid state.
+We can add as many additional modules onto the `nix-shell` as we need, and we
+will still get 1 wrapped Python interpreter. We can start the interpreter
+directly like so:
 
-#### Using pytest {#using-pytest}
+```sh
+$ nix-shell -p "python311.withPackages (ps: with ps; [ numpy toolz requests ])" --run python3
+this derivation will be built:
+  /nix/store/r19yf5qgfiakqlhkgjahbg3zg79549n4-python3-3.11.2-env.drv
+building '/nix/store/r19yf5qgfiakqlhkgjahbg3zg79549n4-python3-3.11.2-env.drv'...
+created 273 symlinks in user environment
+Python 3.11.2 (main, Feb  7 2023, 13:52:42) [GCC 12.2.0] on linux
+Type "help", "copyright", "credits" or "license" for more information.
+>>> import requests
+>>>
+```
+
+Notice that this time it built a new Python environment, which now includes
+`requests`. Building an environment just creates wrapper scripts that expose the
+selected dependencies to the interpreter while re-using the actual modules. This
+means if any other env has installed `requests` or `numpy` in a different
+context, we don't need to recompile them -- we just recompile the wrapper script
+that sets up an interpreter pointing to them. This matters much more for "big"
+modules like `pytorch` or `tensorflow`.
+
+Module names usually match their names on [pypi.org](https://pypi.org/), but
+you can use the [Nixpkgs search website](https://nixos.org/nixos/packages.html)
+to find them as well (along with non-python packages).
+
+At this point we can create throwaway experimental Python environments with
+arbitrary dependencies. This is a good way to get a feel for how the Python
+interpreter and dependencies work in Nix and NixOS, but to do some actual
+development, we'll want to make it a bit more persistent.
+
+##### Running Python scripts and using `nix-shell` as shebang {#running-python-scripts-and-using-nix-shell-as-shebang}
+
+Sometimes, we have a script whose header looks like this:
+
+```python
+#!/usr/bin/env python3
+import numpy as np
+a = np.array([1,2])
+b = np.array([3,4])
+print(f"The dot product of {a} and {b} is: {np.dot(a, b)}")
+```
+
+Executing this script requires a `python3` that has `numpy`. Using what we learned
+in the previous section, we could startup a shell and just run it like so:
+
+```ShellSession
+$ nix-shell -p 'python311.withPackages (ps: with ps; [ numpy ])' --run 'python3 foo.py'
+The dot product of [1 2] and [3 4] is: 11
+```
 
-Pytest is the most common test runner for python repositories. A trivial
-test run would be:
+But if we maintain the script ourselves, and if there are more dependencies, it
+may be nice to encode those dependencies in source to make the script re-usable
+without that bit of knowledge. That can be done by using `nix-shell` as a
+[shebang](https://en.wikipedia.org/wiki/Shebang_(Unix)), like so:
 
+```python
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p "python3.withPackages(ps: [ ps.numpy ])"
+import numpy as np
+a = np.array([1,2])
+b = np.array([3,4])
+print(f"The dot product of {a} and {b} is: {np.dot(a, b)}")
 ```
-  nativeCheckInputs = [ pytest ];
-  checkPhase = ''
-    runHook preCheck
 
-    pytest
+Then we simply execute it, without requiring any environment setup at all!
 
-    runHook postCheck
-  '';
+```sh
+$ ./foo.py
+The dot product of [1 2] and [3 4] is: 11
 ```
 
-However, many repositories' test suites do not translate well to nix's build
-sandbox, and will generally need many tests to be disabled.
-
-To filter tests using pytest, one can do the following:
+If the dependencies are not available on the host where `foo.py` is executed, it
+will build or download them from a Nix binary cache prior to starting up, prior
+that it is executed on a machine with a multi-user nix installation.
 
-```
-  nativeCheckInputs = [ pytest ];
-  # avoid tests which need additional data or touch network
-  checkPhase = ''
-    runHook preCheck
+This provides a way to ship a self bootstrapping Python script, akin to a
+statically linked binary, where it can be run on any machine (provided nix is
+installed) without having to assume that `numpy` is installed globally on the
+system.
 
-    pytest tests/ --ignore=tests/integration -k 'not download and not update' --ignore=tests/test_failing.py
+By default it is pulling the import checkout of Nixpkgs itself from our nix
+channel, which is nice as it cache aligns with our other package builds, but we
+can make it fully reproducible by pinning the `nixpkgs` import:
 
-    runHook postCheck
-  '';
+```python
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p "python3.withPackages (ps: [ ps.numpy ])"
+#!nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/e51209796c4262bfb8908e3d6d72302fe4e96f5f.tar.gz
+import numpy as np
+a = np.array([1,2])
+b = np.array([3,4])
+print(f"The dot product of {a} and {b} is: {np.dot(a, b)}")
 ```
 
-`--ignore` will tell pytest to ignore that file or directory from being
-collected as part of a test run. This is useful is a file uses a package
-which is not available in nixpkgs, thus skipping that test file is much
-easier than having to create a new package.
-
-`-k` is used to define a predicate for test names. In this example, we are
-filtering out tests which contain `download` or `update` in their test case name.
-Only one `-k` argument is allowed, and thus a long predicate should be concatenated
-with “\\” and wrapped to the next line.
+This will execute with the exact same versions of Python 3.10, numpy, and system
+dependencies a year from now as it does today, because it will always use
+exactly git commit `e51209796c4262bfb8908e3d6d72302fe4e96f5f` of Nixpkgs for all
+of the package versions.
 
-*NOTE:* In pytest==6.0.1, the use of “\\” to continue a line (e.g. `-k 'not download \'`) has
-been removed, in this case, it's recommended to use `pytestCheckHook`.
+This is also a great way to ensure the script executes identically on different
+servers.
 
-#### Using pytestCheckHook {#using-pytestcheckhook}
+##### Load environment from `.nix` expression {#load-environment-from-.nix-expression}
 
-`pytestCheckHook` is a convenient hook which will substitute the setuptools
-`test` command for a `checkPhase` which runs `pytest`. This is also beneficial
-when a package may need many items disabled to run the test suite.
+We've now seen how to create an ad-hoc temporary shell session, and how to
+create a single script with Python dependencies, but in the course of normal
+development we're usually working in an entire package repository.
 
-Using the example above, the analogous `pytestCheckHook` usage would be:
+As explained in the Nix manual, `nix-shell` can also load an expression from a
+`.nix` file. Say we want to have Python 3.11, `numpy` and `toolz`, like before,
+in an environment. We can add a `shell.nix` file describing our dependencies:
 
+```nix
+with import <nixpkgs> {};
+(python311.withPackages (ps: with ps; [
+  numpy
+  toolz
+])).env
 ```
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
 
-  # requires additional data
-  pytestFlagsArray = [
-    "tests/"
-    "--ignore=tests/integration"
-  ];
+And then at the command line, just typing `nix-shell` produces the same
+environment as before. In a normal project, we'll likely have many more
+dependencies; this can provide a way for developers to share the environments
+with each other and with CI builders.
 
-  disabledTests = [
-    # touches network
-    "download"
-    "update"
-  ];
+What's happening here?
 
-  disabledTestPaths = [
-    "tests/test_failing.py"
-  ];
-```
+1. We begin with importing the Nix Packages collections. `import <nixpkgs>`
+   imports the `<nixpkgs>` function, `{}` calls it and the `with` statement
+   brings all attributes of `nixpkgs` in the local scope. These attributes form
+   the main package set.
+2. Then we create a Python 3.11 environment with the `withPackages` function, as before.
+3. The `withPackages` function expects us to provide a function as an argument
+   that takes the set of all Python packages and returns a list of packages to
+   include in the environment. Here, we select the packages `numpy` and `toolz`
+   from the package set.
 
-This is especially useful when tests need to be conditionally disabled,
-for example:
+To combine this with `mkShell` you can:
 
-```
-  disabledTests = [
-    # touches network
-    "download"
-    "update"
-  ] ++ lib.optionals (pythonAtLeast "3.8") [
-    # broken due to python3.8 async changes
-    "async"
-  ] ++ lib.optionals stdenv.isDarwin [
-    # can fail when building with other packages
-    "socket"
+```nix
+with import <nixpkgs> {};
+let
+  pythonEnv = python311.withPackages (ps: [
+    ps.numpy
+    ps.toolz
+  ]);
+in mkShell {
+  packages = [
+    pythonEnv
+
+    black
+    mypy
+
+    libffi
+    openssl
   ];
+}
 ```
 
-Trying to concatenate the related strings to disable tests in a regular
-`checkPhase` would be much harder to read. This also enables us to comment on
-why specific tests are disabled.
+This will create a unified environment that has not just our Python interpreter
+and its Python dependencies, but also tools like `black` or `mypy` and libraries
+like `libffi` the `openssl` in scope. This is generic and can span any number of
+tools or languages across the Nixpkgs ecosystem.
 
-#### Using pythonImportsCheck {#using-pythonimportscheck}
+##### Installing environments globally on the system {#installing-environments-globally-on-the-system}
 
-Although unit tests are highly preferred to validate correctness of a package, not
-all packages have test suites that can be run easily, and some have none at all.
-To help ensure the package still works, `pythonImportsCheck` can attempt to import
-the listed modules.
+Up to now, we've been creating environments scoped to an ad-hoc shell session,
+or a single script, or a single project. This is generally advisable, as it
+avoids pollution across contexts.
 
-```
-  pythonImportsCheck = [
-    "requests"
-    "urllib"
-  ];
-```
+However, sometimes we know we will often want a Python with some basic packages,
+and want this available without having to enter into a shell or build context.
+This can be useful to have things like vim/emacs editors and plugins or shell
+tools "just work" without having to set them up, or when running other software
+that expects packages to be installed globally.
 
-roughly translates to:
+To create your own custom environment, create a file in `~/.config/nixpkgs/overlays/`
+that looks like this:
 
-```
-  postCheck = ''
-    PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH
-    python -c "import requests; import urllib"
-  '';
+```nix
+# ~/.config/nixpkgs/overlays/myEnv.nix
+self: super: {
+  myEnv = super.buildEnv {
+    name = "myEnv";
+    paths = [
+      # A Python 3 interpreter with some packages
+      (self.python3.withPackages (
+        ps: with ps; [
+          pyflakes
+          pytest
+          black
+        ]
+      ))
+
+      # Some other packages we'd like as part of this env
+      self.mypy
+      self.black
+      self.ripgrep
+      self.tmux
+    ];
+  };
+}
 ```
 
-However, this is done in its own phase, and not dependent on whether `doCheck = true;`.
+You can then build and install this to your profile with:
 
-This can also be useful in verifying that the package doesn't assume commonly
-present packages (e.g. `setuptools`).
+```sh
+nix-env -iA myEnv
+```
 
-#### Using pythonRelaxDepsHook {#using-pythonrelaxdepshook}
+One limitation of this is that you can only have 1 Python env installed
+globally, since they conflict on the `python` to load out of your `PATH`.
 
-It is common for upstream to specify a range of versions for its package
-dependencies. This makes sense, since it ensures that the package will be built
-with a subset of packages that is well tested. However, this commonly causes
-issues when packaging in Nixpkgs, because the dependencies that this package
-may need are too new or old for the package to build correctly. We also cannot
-package multiple versions of the same package since this may cause conflicts
-in `PYTHONPATH`.
+If you get a conflict or prefer to keep the setup clean, you can have `nix-env`
+atomically *uninstall* all other imperatively installed packages and replace
+your profile with just `myEnv` by using the `--replace` flag.
 
-One way to side step this issue is to relax the dependencies. This can be done
-by either removing the package version range or by removing the package
-declaration entirely. This can be done using the `pythonRelaxDepsHook` hook. For
-example, given the following `requirements.txt` file:
+##### Environment defined in `/etc/nixos/configuration.nix` {#environment-defined-in-etcnixosconfiguration.nix}
 
-```
-pkg1<1.0
-pkg2
-pkg3>=1.0,<=2.0
-```
+For the sake of completeness, here's how to install the environment system-wide
+on NixOS.
 
-we can do:
+```nix
+{ # ...
 
-```
-  nativeBuildInputs = [
-    pythonRelaxDepsHook
-  ];
-  pythonRelaxDeps = [
-    "pkg1"
-    "pkg3"
-  ];
-  pythonRemoveDeps = [
-    "pkg2"
+  environment.systemPackages = with pkgs; [
+    (python310.withPackages(ps: with ps; [ numpy toolz ]))
   ];
+}
 ```
 
-which would result in the following `requirements.txt` file:
-
-```
-pkg1
-pkg3
-```
+### Developing with Python {#developing-with-python}
 
-Another option is to pass `true`, that will relax/remove all dependencies, for
-example:
+Above, we were mostly just focused on use cases and what to do to get started
+creating working Python environments in nix.
 
-```
-  nativeBuildInputs = [ pythonRelaxDepsHook ];
-  pythonRelaxDeps = true;
-```
+Now that you know the basics to be up and running, it is time to take a step
+back and take a deeper look at how Python packages are packaged on Nix. Then,
+we will look at how you can use development mode with your code.
 
-which would result in the following `requirements.txt` file:
+#### Python library packages in Nixpkgs {#python-library-packages-in-nixpkgs}
 
-```
-pkg1
-pkg2
-pkg3
-```
+With Nix all packages are built by functions. The main function in Nix for
+building Python libraries is `buildPythonPackage`. Let's see how we can build the
+`toolz` package.
 
-In general you should always use `pythonRelaxDeps`, because `pythonRemoveDeps`
-will convert build errors into runtime errors. However `pythonRemoveDeps` may
-still be useful in exceptional cases, and also to remove dependencies wrongly
-declared by upstream (for example, declaring `black` as a runtime dependency
-instead of a dev dependency).
+```nix
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
 
-Keep in mind that while the examples above are done with `requirements.txt`,
-`pythonRelaxDepsHook` works by modifying the resulting wheel file, so it should
-work in any of the formats supported by `buildPythonPackage` currently,
-with the exception of `other` (see `format` in
-[`buildPythonPackage` parameters](#buildpythonpackage-parameters) for more details).
+buildPythonPackage rec {
+  pname = "toolz";
+  version = "0.10.0";
+  format = "setuptools";
 
-#### Using unittestCheckHook {#using-unittestcheckhook}
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-CP3V73yWSArRHBLUct4hrNMjWZlvaaUlkpm1QP66RWA=";
+  };
 
-`unittestCheckHook` is a hook which will substitute the setuptools `test` command for a `checkPhase` which runs `python -m unittest discover`:
+  # has no tests
+  doCheck = false;
 
-```
-  nativeCheckInputs = [
-    unittestCheckHook
+  pythonImportsCheck = [
+    "toolz.itertoolz"
+    "toolz.functoolz"
+    "toolz.dicttoolz"
   ];
 
-  unittestFlagsArray = [
-    "-s" "tests" "-v"
-  ];
+  meta = with lib; {
+    changelog = "https://github.com/pytoolz/toolz/releases/tag/${version}";
+    homepage = "https://github.com/pytoolz/toolz";
+    description = "List processing tools and functional utilities";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ fridh ];
+  };
+}
 ```
 
-#### Using sphinxHook {#using-sphinxhook}
+What happens here? The function `buildPythonPackage` is called and as argument
+it accepts a set. In this case the set is a recursive set, `rec`. One of the
+arguments is the name of the package, which consists of a basename (generally
+following the name on PyPi) and a version. Another argument, `src` specifies the
+source, which in this case is fetched from PyPI using the helper function
+`fetchPypi`. The argument `doCheck` is used to set whether tests should be run
+when building the package. Since there are no tests, we rely on `pythonImportsCheck`
+to test whether the package can be imported. Furthermore, we specify some meta
+information. The output of the function is a derivation.
 
-The `sphinxHook` is a helpful tool to build documentation and manpages
-using the popular Sphinx documentation generator.
-It is setup to automatically find common documentation source paths and
-render them using the default `html` style.
+An expression for `toolz` can be found in the Nixpkgs repository. As explained
+in the introduction of this Python section, a derivation of `toolz` is available
+for each interpreter version, e.g. `python311.pkgs.toolz` refers to the `toolz`
+derivation corresponding to the CPython 3.11 interpreter.
 
-```
-  outputs = [
-    "out"
-    "doc"
-  ];
+The above example works when you're directly working on
+`pkgs/top-level/python-packages.nix` in the Nixpkgs repository. Often though,
+you will want to test a Nix expression outside of the Nixpkgs tree.
 
-  nativeBuildInputs = [
-    sphinxHook
-  ];
-```
+The following expression creates a derivation for the `toolz` package,
+and adds it along with a `numpy` package to a Python environment.
 
-The hook will automatically build and install the artifact into the
-`doc` output, if it exists. It also provides an automatic diversion
-for the artifacts of the `man` builder into the `man` target.
+```nix
+with import <nixpkgs> {};
 
-```
-  outputs = [
-    "out"
-    "doc"
-    "man"
-  ];
+( let
+    my_toolz = python311.pkgs.buildPythonPackage rec {
+      pname = "toolz";
+      version = "0.10.0";
+      format = "setuptools";
 
-  # Use multiple builders
-  sphinxBuilders = [
-    "singlehtml"
-    "man"
-  ];
-```
+      src = fetchPypi {
+        inherit pname version;
+        hash = "sha256-CP3V73yWSArRHBLUct4hrNMjWZlvaaUlkpm1QP66RWA=";
+      };
 
-Overwrite `sphinxRoot` when the hook is unable to find your
-documentation source root.
+      # has no tests
+      doCheck = false;
 
-```
-  # Configure sphinxRoot for uncommon paths
-  sphinxRoot = "weird/docs/path";
-```
+      meta = {
+        homepage = "https://github.com/pytoolz/toolz/";
+        description = "List processing tools and functional utilities";
+        # [...]
+      };
+    };
 
-The hook is also available to packages outside the python ecosystem by
-referencing it using `sphinxHook` from top-level.
+  in python311.withPackages (ps: with ps; [
+    numpy
+    my_toolz
+  ])
+).env
+```
 
-### Develop local package {#develop-local-package}
+Executing `nix-shell` will result in an environment in which you can use
+Python 3.11 and the `toolz` package. As you can see we had to explicitly mention
+for which Python version we want to build a package.
 
-As a Python developer you're likely aware of [development mode](http://setuptools.readthedocs.io/en/latest/setuptools.html#development-mode)
-(`python setup.py develop`); instead of installing the package this command
-creates a special link to the project code. That way, you can run updated code
-without having to reinstall after each and every change you make. Development
-mode is also available. Let's see how you can use it.
+So, what did we do here? Well, we took the Nix expression that we used earlier
+to build a Python environment, and said that we wanted to include our own
+version of `toolz`, named `my_toolz`. To introduce our own package in the scope
+of `withPackages` we used a `let` expression. You can see that we used
+`ps.numpy` to select numpy from the nixpkgs package set (`ps`). We did not take
+`toolz` from the Nixpkgs package set this time, but instead took our own version
+that we introduced with the `let` expression.
 
-In the previous Nix expression the source was fetched from a url. We can also
-refer to a local source instead using `src = ./path/to/source/tree;`
+#### Handling dependencies {#handling-dependencies}
 
-If we create a `shell.nix` file which calls `buildPythonPackage`, and if `src`
-is a local source, and if the local source has a `setup.py`, then development
-mode is activated.
+Our example, `toolz`, does not have any dependencies on other Python packages or
+system libraries. According to the manual, `buildPythonPackage` uses the
+arguments `buildInputs` and `propagatedBuildInputs` to specify dependencies. If
+something is exclusively a build-time dependency, then the dependency should be
+included in `buildInputs`, but if it is (also) a runtime dependency, then it
+should be added to `propagatedBuildInputs`. Test dependencies are considered
+build-time dependencies and passed to `nativeCheckInputs`.
 
-In the following example, we create a simple environment that has a Python 3.11
-version of our package in it, as well as its dependencies and other packages we
-like to have in the environment, all specified with `propagatedBuildInputs`.
-Indeed, we can just add any package we like to have in our environment to
-`propagatedBuildInputs`.
+The following example shows which arguments are given to `buildPythonPackage` in
+order to build [`datashape`](https://github.com/blaze/datashape).
 
 ```nix
-with import <nixpkgs> {};
-with python311Packages;
+{ lib
+, buildPythonPackage
+, fetchPypi
+
+# dependencies
+, numpy, multipledispatch, python-dateutil
+
+# tests
+, pytest
+}:
 
 buildPythonPackage rec {
-  name = "mypackage";
-  src = ./path/to/package/source;
+  pname = "datashape";
+  version = "0.4.7";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-FLLvdm1MllKrgTGC6Gb0k0deZeVYvtCCLji/B7uhong=";
+  };
+
   propagatedBuildInputs = [
-    pytest
+    multipledispatch
     numpy
-    pkgs.libsndfile
+    python-dateutil
   ];
-}
-```
-
-It is important to note that due to how development mode is implemented on Nix
-it is not possible to have multiple packages simultaneously in development mode.
-
-### Organising your packages {#organising-your-packages}
 
-So far we discussed how you can use Python on Nix, and how you can develop with
-it. We've looked at how you write expressions to package Python packages, and we
-looked at how you can create environments in which specified packages are
-available.
-
-At some point you'll likely have multiple packages which you would
-like to be able to use in different projects. In order to minimise unnecessary
-duplication we now look at how you can maintain a repository with your
-own packages. The important functions here are `import` and `callPackage`.
+  nativeCheckInputs = [
+    pytest
+  ];
 
-### Including a derivation using `callPackage` {#including-a-derivation-using-callpackage}
+  meta = with lib; {
+    changelog = "https://github.com/blaze/datashape/releases/tag/${version}";
+    homepage = "https://github.com/ContinuumIO/datashape";
+    description = "A data description language";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ fridh ];
+  };
+}
+```
 
-Earlier we created a Python environment using `withPackages`, and included the
-`toolz` package via a `let` expression.
-Let's split the package definition from the environment definition.
+We can see several runtime dependencies, `numpy`, `multipledispatch`, and
+`python-dateutil`. Furthermore, we have `nativeCheckInputs` with `pytest`.
+`pytest` is a test runner and is only used during the `checkPhase` and is
+therefore not added to `propagatedBuildInputs`.
 
-We first create a function that builds `toolz` in `~/path/to/toolz/release.nix`
+In the previous case we had only dependencies on other Python packages to consider.
+Occasionally you have also system libraries to consider. E.g., `lxml` provides
+Python bindings to `libxml2` and `libxslt`. These libraries are only required
+when building the bindings and are therefore added as `buildInputs`.
 
 ```nix
 { lib
 , buildPythonPackage
+, fetchPypi
+, libxml2
+, libxslt
 }:
 
 buildPythonPackage rec {
-  pname = "toolz";
-  version = "0.10.0";
+  pname = "lxml";
+  version = "3.4.4";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-CP3V73yWSArRHBLUct4hrNMjWZlvaaUlkpm1QP66RWA=";
+    hash = "sha256-s9NiusRxFydHzaNRMjjxFcvWxfi45jGb9ql6eJJyQJk=";
   };
 
+  buildInputs = [
+    libxml2
+    libxslt
+  ];
+
   meta = with lib; {
-    changelog = "https://github.com/pytoolz/toolz/releases/tag/${version}";
-    homepage = "https://github.com/pytoolz/toolz/";
-    description = "List processing tools and functional utilities";
+    changelog = "https://github.com/lxml/lxml/releases/tag/lxml-${version}";
+    description = "Pythonic binding for the libxml2 and libxslt libraries";
+    homepage = "https://lxml.de";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ fridh ];
+    maintainers = with maintainers; [ sjourdois ];
   };
 }
 ```
 
-It takes an argument `buildPythonPackage`. We now call this function using
-`callPackage` in the definition of our environment
-
-```nix
-with import <nixpkgs> {};
-
-( let
-    toolz = callPackage /path/to/toolz/release.nix {
-      buildPythonPackage = python310
-Packages.buildPythonPackage;
-    };
-  in python310.withPackages (ps: [
-    ps.numpy
-    toolz
-  ])
-).env
-```
-
-Important to remember is that the Python version for which the package is made
-depends on the `python` derivation that is passed to `buildPythonPackage`. Nix
-tries to automatically pass arguments when possible, which is why generally you
-don't explicitly define which `python` derivation should be used. In the above
-example we use `buildPythonPackage` that is part of the set `python3Packages`,
-and in this case the `python3` interpreter is automatically used.
-
-## Reference {#reference}
-
-### Interpreters {#interpreters}
-
-| Package    | Aliases         | Interpreter |
-|------------|-----------------|-------------|
-| python27   | python2, python | CPython 2.7 |
-| python38   |                 | CPython 3.8 |
-| python39   |                 | CPython 3.9 |
-| python310  | python3         | CPython 3.10 |
-| python311  |                 | CPython 3.11 |
-| python312  |                 | CPython 3.12 |
-| pypy27     | pypy2, pypy     | PyPy2.7 |
-| pypy39     | pypy3           | PyPy 3.9 |
-
-The Nix expressions for the interpreters can be found in
-`pkgs/development/interpreters/python`.
-
-All packages depending on any Python interpreter get appended
-`out/{python.sitePackages}` to `$PYTHONPATH` if such directory
-exists.
-
-#### Missing `tkinter` module standard library {#missing-tkinter-module-standard-library}
-
-To reduce closure size the `Tkinter`/`tkinter` is available as a separate package, `pythonPackages.tkinter`.
-
-#### Attributes on interpreters packages {#attributes-on-interpreters-packages}
-
-Each interpreter has the following attributes:
-
-- `libPrefix`. Name of the folder in `${python}/lib/` for corresponding interpreter.
-- `interpreter`. Alias for `${python}/bin/${executable}`.
-- `buildEnv`. Function to build python interpreter environments with extra packages bundled together. See section *python.buildEnv function* for usage and documentation.
-- `withPackages`. Simpler interface to `buildEnv`. See section *python.withPackages function* for usage and documentation.
-- `sitePackages`. Alias for `lib/${libPrefix}/site-packages`.
-- `executable`. Name of the interpreter executable, e.g. `python3.10`.
-- `pkgs`. Set of Python packages for that specific interpreter. The package set can be modified by overriding the interpreter and passing `packageOverrides`.
-
-### Building packages and applications {#building-packages-and-applications}
-
-Python libraries and applications that use `setuptools` or
-`distutils` are typically built with respectively the `buildPythonPackage` and
-`buildPythonApplication` functions. These two functions also support installing a `wheel`.
-
-All Python packages reside in `pkgs/top-level/python-packages.nix` and all
-applications elsewhere. In case a package is used as both a library and an
-application, then the package should be in `pkgs/top-level/python-packages.nix`
-since only those packages are made available for all interpreter versions. The
-preferred location for library expressions is in
-`pkgs/development/python-modules`. It is important that these packages are
-called from `pkgs/top-level/python-packages.nix` and not elsewhere, to guarantee
-the right version of the package is built.
-
-Based on the packages defined in `pkgs/top-level/python-packages.nix` an
-attribute set is created for each available Python interpreter. The available
-sets are
-
-* `pkgs.python27Packages`
-* `pkgs.python3Packages`
-* `pkgs.python38Packages`
-* `pkgs.python39Packages`
-* `pkgs.python310Packages`
-* `pkgs.python311Packages`
-* `pkgs.pypyPackages`
-
-and the aliases
-
-* `pkgs.python2Packages` pointing to `pkgs.python27Packages`
-* `pkgs.python3Packages` pointing to `pkgs.python310Packages`
-* `pkgs.pythonPackages` pointing to `pkgs.python2Packages`
-
-#### `buildPythonPackage` function {#buildpythonpackage-function}
-
-The `buildPythonPackage` function is implemented in
-`pkgs/development/interpreters/python/mk-python-derivation.nix`
-using setup hooks.
+In this example `lxml` and Nix are able to work out exactly where the relevant
+files of the dependencies are. This is not always the case.
 
-The following is an example:
+The example below shows bindings to The Fastest Fourier Transform in the West,
+commonly known as FFTW. On Nix we have separate packages of FFTW for the
+different types of floats (`"single"`, `"double"`, `"long-double"`). The
+bindings need all three types, and therefore we add all three as `buildInputs`.
+The bindings don't expect to find each of them in a different folder, and
+therefore we have to set `LDFLAGS` and `CFLAGS`.
 
 ```nix
 { lib
 , buildPythonPackage
 , fetchPypi
 
-# build-system
-, setuptools-scm
-
 # dependencies
-, attrs
-, pluggy
-, py
-, setuptools
-, six
-
-# tests
-, hypothesis
- }:
+, fftw
+, fftwFloat
+, fftwLongDouble
+, numpy
+, scipy
+}:
 
 buildPythonPackage rec {
-  pname = "pytest";
-  version = "3.3.1";
+  pname = "pyFFTW";
+  version = "0.9.2";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-z4Q23FnYaVNG/NOrKW3kZCXsqwDWQJbOvnn7Ueyy65M=";
+    hash = "sha256-9ru2r6kwhUCaskiFoaPNuJCfCVoUL01J40byvRt4kHQ=";
   };
 
-  postPatch = ''
-    # don't test bash builtins
-    rm testing/test_argcomplete.py
-  '';
-
-  nativeBuildInputs = [
-    setuptools-scm
+  buildInputs = [
+    fftw
+    fftwFloat
+    fftwLongDouble
   ];
 
   propagatedBuildInputs = [
-    attrs
-    py
-    setuptools
-    six
-    pluggy
+    numpy
+    scipy
   ];
 
-  nativeCheckInputs = [
-    hypothesis
-  ];
+  preConfigure = ''
+    export LDFLAGS="-L${fftw.dev}/lib -L${fftwFloat.out}/lib -L${fftwLongDouble.out}/lib"
+    export CFLAGS="-I${fftw.dev}/include -I${fftwFloat.dev}/include -I${fftwLongDouble.dev}/include"
+  '';
+
+  # Tests cannot import pyfftw. pyfftw works fine though.
+  doCheck = false;
 
   meta = with lib; {
-    changelog = "https://github.com/pytest-dev/pytest/releases/tag/${version}";
-    description = "Framework for writing tests";
-    homepage = "https://github.com/pytest-dev/pytest";
-    license = licenses.mit;
-    maintainers = with maintainers; [ domenkozar lovek323 madjar lsix ];
+    changelog = "https://github.com/pyFFTW/pyFFTW/releases/tag/v${version}";
+    description = "A pythonic wrapper around FFTW, the FFT library, presenting a unified interface for all the supported transforms";
+    homepage = "http://hgomersall.github.com/pyFFTW";
+    license = with licenses; [ bsd2 bsd3 ];
+    maintainers = with maintainers; [ fridh ];
   };
 }
 ```
 
-The `buildPythonPackage` mainly does four things:
-
-* In the `buildPhase`, it calls `${python.pythonForBuild.interpreter} setup.py bdist_wheel` to
-  build a wheel binary zipfile.
-* In the `installPhase`, it installs the wheel file using `pip install *.whl`.
-* In the `postFixup` phase, the `wrapPythonPrograms` bash function is called to
-  wrap all programs in the `$out/bin/*` directory to include `$PATH`
-  environment variable and add dependent libraries to script's `sys.path`.
-* In the `installCheck` phase, `${python.interpreter} setup.py test` is run.
-
-By default tests are run because `doCheck = true`. Test dependencies, like
-e.g. the test runner, should be added to `nativeCheckInputs`.
-
-By default `meta.platforms` is set to the same value
-as the interpreter unless overridden otherwise.
-
-##### `buildPythonPackage` parameters {#buildpythonpackage-parameters}
+Note also the line `doCheck = false;`, we explicitly disabled running the test-suite.
 
-All parameters from `stdenv.mkDerivation` function are still supported. The
-following are specific to `buildPythonPackage`:
+#### Testing Python Packages {#testing-python-packages}
 
-* `catchConflicts ? true`: If `true`, abort package build if a package name
-  appears more than once in dependency tree. Default is `true`.
-* `disabled ? false`: If `true`, package is not built for the particular Python
-  interpreter version.
-* `dontWrapPythonPrograms ? false`: Skip wrapping of Python programs.
-* `permitUserSite ? false`: Skip setting the `PYTHONNOUSERSITE` environment
-  variable in wrapped programs.
-* `format ? "setuptools"`: Format of the source. Valid options are
-  `"setuptools"`, `"pyproject"`, `"flit"`, `"wheel"`, and `"other"`.
-  `"setuptools"` is for when the source has a `setup.py` and `setuptools` is
-  used to build a wheel, `flit`, in case `flit` should be used to build a wheel,
-  and `wheel` in case a wheel is provided. Use `other` when a custom
-  `buildPhase` and/or `installPhase` is needed.
-* `makeWrapperArgs ? []`: A list of strings. Arguments to be passed to
-  `makeWrapper`, which wraps generated binaries. By default, the arguments to
-  `makeWrapper` set `PATH` and `PYTHONPATH` environment variables before calling
-  the binary. Additional arguments here can allow a developer to set environment
-  variables which will be available when the binary is run. For example,
-  `makeWrapperArgs = ["--set FOO BAR" "--set BAZ QUX"]`.
-* `namePrefix`: Prepends text to `${name}` parameter. In case of libraries, this
-  defaults to `"python3.8-"` for Python 3.8, etc., and in case of applications to `""`.
-* `pipInstallFlags ? []`: A list of strings. Arguments to be passed to `pip
-  install`. To pass options to `python setup.py install`, use
-  `--install-option`. E.g., `pipInstallFlags=["--install-option='--cpp_implementation'"]`.
-* `pipBuildFlags ? []`: A list of strings. Arguments to be passed to `pip wheel`.
-* `pypaBuildFlags ? []`: A list of strings. Arguments to be passed to `python -m build --wheel`.
-* `pythonPath ? []`: List of packages to be added into `$PYTHONPATH`. Packages
-  in `pythonPath` are not propagated (contrary to `propagatedBuildInputs`).
-* `preShellHook`: Hook to execute commands before `shellHook`.
-* `postShellHook`: Hook to execute commands after `shellHook`.
-* `removeBinByteCode ? true`: Remove bytecode from `/bin`. Bytecode is only
-  created when the filenames end with `.py`.
-* `setupPyGlobalFlags ? []`: List of flags passed to `setup.py` command.
-* `setupPyBuildFlags ? []`: List of flags passed to `setup.py build_ext` command.
+It is highly encouraged to have testing as part of the package build. This
+helps to avoid situations where the package was able to build and install,
+but is not usable at runtime. Currently, all packages will use the `test`
+command provided by the setup.py (i.e. `python setup.py test`). However,
+this is currently deprecated https://github.com/pypa/setuptools/pull/1878
+and your package should provide its own checkPhase.
 
-The `stdenv.mkDerivation` function accepts various parameters for describing
-build inputs (see "Specifying dependencies"). The following are of special
-interest for Python packages, either because these are primarily used, or
-because their behaviour is different:
+*NOTE:* The `checkPhase` for python maps to the `installCheckPhase` on a
+normal derivation. This is due to many python packages not behaving well
+to the pre-installed version of the package. Version info, and natively
+compiled extensions generally only exist in the install directory, and
+thus can cause issues when a test suite asserts on that behavior.
 
-* `nativeBuildInputs ? []`: Build-time only dependencies. Typically executables
-  as well as the items listed in `setup_requires`.
-* `buildInputs ? []`: Build and/or run-time dependencies that need to be
-  compiled for the host machine. Typically non-Python libraries which are being
-  linked.
-* `nativeCheckInputs ? []`: Dependencies needed for running the `checkPhase`. These
-  are added to `nativeBuildInputs` when `doCheck = true`. Items listed in
-  `tests_require` go here.
-* `propagatedBuildInputs ? []`: Aside from propagating dependencies,
-  `buildPythonPackage` also injects code into and wraps executables with the
-  paths included in this list. Items listed in `install_requires` go here.
+*NOTE:* Tests should only be disabled if they don't agree with nix
+(e.g. external dependencies, network access, flakey tests), however,
+as many tests should be enabled as possible. Failing tests can still be
+a good indication that the package is not in a valid state.
 
-##### Overriding Python packages {#overriding-python-packages}
+#### Using pytest {#using-pytest}
 
-The `buildPythonPackage` function has a `overridePythonAttrs` method that can be
-used to override the package. In the following example we create an environment
-where we have the `blaze` package using an older version of `pandas`. We
-override first the Python interpreter and pass `packageOverrides` which contains
-the overrides for packages in the package set.
+Pytest is the most common test runner for python repositories. A trivial
+test run would be:
 
-```nix
-with import <nixpkgs> {};
+```
+  nativeCheckInputs = [ pytest ];
+  checkPhase = ''
+    runHook preCheck
 
-(let
-  python = let
-    packageOverrides = self: super: {
-      pandas = super.pandas.overridePythonAttrs(old: rec {
-        version = "0.19.1";
-        src =  fetchPypi {
-          pname = "pandas";
-          inherit version;
-          hash = "sha256-JQn+rtpy/OA2deLszSKEuxyttqBzcAil50H+JDHUdCE=";
-        };
-      });
-    };
-  in pkgs.python3.override {inherit packageOverrides; self = python;};
+    pytest
 
-in python.withPackages(ps: [ ps.blaze ])).env
+    runHook postCheck
+  '';
 ```
 
-The next example shows a non trivial overriding of the `blas` implementation to
-be used through out all of the Python package set:
+However, many repositories' test suites do not translate well to nix's build
+sandbox, and will generally need many tests to be disabled.
+
+To filter tests using pytest, one can do the following:
 
-```nix
-python3MyBlas = pkgs.python3.override {
-  packageOverrides = self: super: {
-    # We need toPythonModule for the package set to evaluate this
-    blas = super.toPythonModule(super.pkgs.blas.override {
-      blasProvider = super.pkgs.mkl;
-    });
-    lapack = super.toPythonModule(super.pkgs.lapack.override {
-      lapackProvider = super.pkgs.mkl;
-    });
-  };
-};
 ```
+  nativeCheckInputs = [ pytest ];
+  # avoid tests which need additional data or touch network
+  checkPhase = ''
+    runHook preCheck
 
-This is particularly useful for numpy and scipy users who want to gain speed with other blas implementations.
-Note that using simply `scipy = super.scipy.override { blas = super.pkgs.mkl; };` will likely result in
-compilation issues, because scipy dependencies need to use the same blas implementation as well.
+    pytest tests/ --ignore=tests/integration -k 'not download and not update' --ignore=tests/test_failing.py
 
-#### `buildPythonApplication` function {#buildpythonapplication-function}
+    runHook postCheck
+  '';
+```
 
-The `buildPythonApplication` function is practically the same as
-`buildPythonPackage`. The main purpose of this function is to build a Python
-package where one is interested only in the executables, and not importable
-modules. For that reason, when adding this package to a `python.buildEnv`, the
-modules won't be made available.
+`--ignore` will tell pytest to ignore that file or directory from being
+collected as part of a test run. This is useful is a file uses a package
+which is not available in nixpkgs, thus skipping that test file is much
+easier than having to create a new package.
 
-Another difference is that `buildPythonPackage` by default prefixes the names of
-the packages with the version of the interpreter. Because this is irrelevant for
-applications, the prefix is omitted.
+`-k` is used to define a predicate for test names. In this example, we are
+filtering out tests which contain `download` or `update` in their test case name.
+Only one `-k` argument is allowed, and thus a long predicate should be concatenated
+with “\\” and wrapped to the next line.
 
-When packaging a Python application with `buildPythonApplication`, it should be
-called with `callPackage` and passed `python` or `pythonPackages` (possibly
-specifying an interpreter version), like this:
+*NOTE:* In pytest==6.0.1, the use of “\\” to continue a line (e.g. `-k 'not download \'`) has
+been removed, in this case, it's recommended to use `pytestCheckHook`.
 
-```nix
-{ lib
-, python3
-, fetchPypi
-}:
+#### Using pytestCheckHook {#using-pytestcheckhook}
 
-python3.pkgs.buildPythonApplication rec {
-  pname = "luigi";
-  version = "2.7.9";
-  format = "setuptools";
+`pytestCheckHook` is a convenient hook which will substitute the setuptools
+`test` command for a `checkPhase` which runs `pytest`. This is also beneficial
+when a package may need many items disabled to run the test suite.
 
-  src = fetchPypi {
-    inherit pname version;
-    hash  = "sha256-Pe229rT0aHwA98s+nTHQMEFKZPo/yw6sot8MivFDvAw=";
-  };
+Using the example above, the analogous `pytestCheckHook` usage would be:
 
-  propagatedBuildInputs = with python3.pkgs; [
-    tornado
-    python-daemon
+```
+  nativeCheckInputs = [
+    pytestCheckHook
   ];
 
-  meta = with lib; {
-    ...
-  };
-}
+  # requires additional data
+  pytestFlagsArray = [
+    "tests/"
+    "--ignore=tests/integration"
+  ];
+
+  disabledTests = [
+    # touches network
+    "download"
+    "update"
+  ];
+
+  disabledTestPaths = [
+    "tests/test_failing.py"
+  ];
 ```
 
-This is then added to `all-packages.nix` just as any other application would be.
+This is especially useful when tests need to be conditionally disabled,
+for example:
 
-```nix
-luigi = callPackage ../applications/networking/cluster/luigi { };
+```
+  disabledTests = [
+    # touches network
+    "download"
+    "update"
+  ] ++ lib.optionals (pythonAtLeast "3.8") [
+    # broken due to python3.8 async changes
+    "async"
+  ] ++ lib.optionals stdenv.isDarwin [
+    # can fail when building with other packages
+    "socket"
+  ];
 ```
 
-Since the package is an application, a consumer doesn't need to care about
-Python versions or modules, which is why they don't go in `pythonPackages`.
+Trying to concatenate the related strings to disable tests in a regular
+`checkPhase` would be much harder to read. This also enables us to comment on
+why specific tests are disabled.
 
-#### `toPythonApplication` function {#topythonapplication-function}
+#### Using pythonImportsCheck {#using-pythonimportscheck}
 
-A distinction is made between applications and libraries, however, sometimes a
-package is used as both. In this case the package is added as a library to
-`python-packages.nix` and as an application to `all-packages.nix`. To reduce
-duplication the `toPythonApplication` can be used to convert a library to an
-application.
+Although unit tests are highly preferred to validate correctness of a package, not
+all packages have test suites that can be run easily, and some have none at all.
+To help ensure the package still works, `pythonImportsCheck` can attempt to import
+the listed modules.
 
-The Nix expression shall use `buildPythonPackage` and be called from
-`python-packages.nix`. A reference shall be created from `all-packages.nix` to
-the attribute in `python-packages.nix`, and the `toPythonApplication` shall be
-applied to the reference:
+```
+  pythonImportsCheck = [
+    "requests"
+    "urllib"
+  ];
+```
 
-```nix
-youtube-dl = with pythonPackages; toPythonApplication youtube-dl;
+roughly translates to:
+
+```
+  postCheck = ''
+    PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH
+    python -c "import requests; import urllib"
+  '';
 ```
 
-#### `toPythonModule` function {#topythonmodule-function}
+However, this is done in its own phase, and not dependent on whether `doCheck = true;`.
 
-In some cases, such as bindings, a package is created using
-`stdenv.mkDerivation` and added as attribute in `all-packages.nix`. The Python
-bindings should be made available from `python-packages.nix`. The
-`toPythonModule` function takes a derivation and makes certain Python-specific
-modifications.
+This can also be useful in verifying that the package doesn't assume commonly
+present packages (e.g. `setuptools`).
+
+#### Using pythonRelaxDepsHook {#using-pythonrelaxdepshook}
+
+It is common for upstream to specify a range of versions for its package
+dependencies. This makes sense, since it ensures that the package will be built
+with a subset of packages that is well tested. However, this commonly causes
+issues when packaging in Nixpkgs, because the dependencies that this package
+may need are too new or old for the package to build correctly. We also cannot
+package multiple versions of the same package since this may cause conflicts
+in `PYTHONPATH`.
+
+One way to side step this issue is to relax the dependencies. This can be done
+by either removing the package version range or by removing the package
+declaration entirely. This can be done using the `pythonRelaxDepsHook` hook. For
+example, given the following `requirements.txt` file:
 
-```nix
-opencv = toPythonModule (pkgs.opencv.override {
-  enablePython = true;
-  pythonPackages = self;
-});
+```
+pkg1<1.0
+pkg2
+pkg3>=1.0,<=2.0
 ```
 
-Do pay attention to passing in the right Python version!
+we can do:
 
-#### `python.buildEnv` function {#python.buildenv-function}
+```
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+  pythonRelaxDeps = [
+    "pkg1"
+    "pkg3"
+  ];
+  pythonRemoveDeps = [
+    "pkg2"
+  ];
+```
 
-Python environments can be created using the low-level `pkgs.buildEnv` function.
-This example shows how to create an environment that has the Pyramid Web Framework.
-Saving the following as `default.nix`
+which would result in the following `requirements.txt` file:
+
+```
+pkg1
+pkg3
+```
 
-```nix
-with import <nixpkgs> {};
+Another option is to pass `true`, that will relax/remove all dependencies, for
+example:
 
-python.buildEnv.override {
-  extraLibs = [ pythonPackages.pyramid ];
-  ignoreCollisions = true;
-}
+```
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
+  pythonRelaxDeps = true;
 ```
 
-and running `nix-build` will create
+which would result in the following `requirements.txt` file:
 
 ```
-/nix/store/cf1xhjwzmdki7fasgr4kz6di72ykicl5-python-2.7.8-env
+pkg1
+pkg2
+pkg3
 ```
 
-with wrapped binaries in `bin/`.
+In general you should always use `pythonRelaxDeps`, because `pythonRemoveDeps`
+will convert build errors into runtime errors. However `pythonRemoveDeps` may
+still be useful in exceptional cases, and also to remove dependencies wrongly
+declared by upstream (for example, declaring `black` as a runtime dependency
+instead of a dev dependency).
 
-You can also use the `env` attribute to create local environments with needed
-packages installed. This is somewhat comparable to `virtualenv`. For example,
-running `nix-shell` with the following `shell.nix`
+Keep in mind that while the examples above are done with `requirements.txt`,
+`pythonRelaxDepsHook` works by modifying the resulting wheel file, so it should
+work in any of the formats supported by `buildPythonPackage` currently,
+with the exception of `other` (see `format` in
+[`buildPythonPackage` parameters](#buildpythonpackage-parameters) for more details).
 
-```nix
-with import <nixpkgs> {};
+#### Using unittestCheckHook {#using-unittestcheckhook}
 
-(python3.buildEnv.override {
-  extraLibs = with python3Packages; [
-    numpy
-    requests
+`unittestCheckHook` is a hook which will substitute the setuptools `test` command for a `checkPhase` which runs `python -m unittest discover`:
+
+```
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
+
+  unittestFlagsArray = [
+    "-s" "tests" "-v"
   ];
-}).env
 ```
 
-will drop you into a shell where Python will have the
-specified packages in its path.
+#### Using sphinxHook {#using-sphinxhook}
 
-##### `python.buildEnv` arguments {#python.buildenv-arguments}
+The `sphinxHook` is a helpful tool to build documentation and manpages
+using the popular Sphinx documentation generator.
+It is setup to automatically find common documentation source paths and
+render them using the default `html` style.
+
+```
+  outputs = [
+    "out"
+    "doc"
+  ];
 
+  nativeBuildInputs = [
+    sphinxHook
+  ];
+```
 
-* `extraLibs`: List of packages installed inside the environment.
-* `postBuild`: Shell command executed after the build of environment.
-* `ignoreCollisions`: Ignore file collisions inside the environment (default is `false`).
-* `permitUserSite`: Skip setting the `PYTHONNOUSERSITE` environment variable in
-  wrapped binaries in the environment.
+The hook will automatically build and install the artifact into the
+`doc` output, if it exists. It also provides an automatic diversion
+for the artifacts of the `man` builder into the `man` target.
 
-#### `python.withPackages` function {#python.withpackages-function}
+```
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
 
-The `python.withPackages` function provides a simpler interface to the `python.buildEnv` functionality.
-It takes a function as an argument that is passed the set of python packages and returns the list
-of the packages to be included in the environment. Using the `withPackages` function, the previous
-example for the Pyramid Web Framework environment can be written like this:
+  # Use multiple builders
+  sphinxBuilders = [
+    "singlehtml"
+    "man"
+  ];
+```
 
-```nix
-with import <nixpkgs> {};
+Overwrite `sphinxRoot` when the hook is unable to find your
+documentation source root.
 
-python.withPackages (ps: [ ps.pyramid ])
+```
+  # Configure sphinxRoot for uncommon paths
+  sphinxRoot = "weird/docs/path";
 ```
 
-`withPackages` passes the correct package set for the specific interpreter
-version as an argument to the function. In the above example, `ps` equals
-`pythonPackages`. But you can also easily switch to using python3:
+The hook is also available to packages outside the python ecosystem by
+referencing it using `sphinxHook` from top-level.
 
-```nix
-with import <nixpkgs> {};
+### Develop local package {#develop-local-package}
 
-python3.withPackages (ps: [ ps.pyramid ])
-```
+As a Python developer you're likely aware of [development mode](http://setuptools.readthedocs.io/en/latest/setuptools.html#development-mode)
+(`python setup.py develop`); instead of installing the package this command
+creates a special link to the project code. That way, you can run updated code
+without having to reinstall after each and every change you make. Development
+mode is also available. Let's see how you can use it.
 
-Now, `ps` is set to `python3Packages`, matching the version of the interpreter.
+In the previous Nix expression the source was fetched from a url. We can also
+refer to a local source instead using `src = ./path/to/source/tree;`
 
-As `python.withPackages` simply uses `python.buildEnv` under the hood, it also
-supports the `env` attribute. The `shell.nix` file from the previous section can
-thus be also written like this:
+If we create a `shell.nix` file which calls `buildPythonPackage`, and if `src`
+is a local source, and if the local source has a `setup.py`, then development
+mode is activated.
+
+In the following example, we create a simple environment that has a Python 3.11
+version of our package in it, as well as its dependencies and other packages we
+like to have in the environment, all specified with `propagatedBuildInputs`.
+Indeed, we can just add any package we like to have in our environment to
+`propagatedBuildInputs`.
 
 ```nix
 with import <nixpkgs> {};
+with python311Packages;
 
-(python3.withPackages (ps: with ps; [
-  numpy
-  requests
-])).env
+buildPythonPackage rec {
+  name = "mypackage";
+  src = ./path/to/package/source;
+  propagatedBuildInputs = [
+    pytest
+    numpy
+    pkgs.libsndfile
+  ];
+}
 ```
 
-In contrast to `python.buildEnv`, `python.withPackages` does not support the
-more advanced options such as `ignoreCollisions = true` or `postBuild`. If you
-need them, you have to use `python.buildEnv`.
-
-Python 2 namespace packages may provide `__init__.py` that collide. In that case
-`python.buildEnv` should be used with `ignoreCollisions = true`.
-
-#### Setup hooks {#setup-hooks}
+It is important to note that due to how development mode is implemented on Nix
+it is not possible to have multiple packages simultaneously in development mode.
 
-The following are setup hooks specifically for Python packages. Most of these
-are used in `buildPythonPackage`.
+### Organising your packages {#organising-your-packages}
 
-- `eggUnpackhook` to move an egg to the correct folder so it can be installed
-  with the `eggInstallHook`
-- `eggBuildHook` to skip building for eggs.
-- `eggInstallHook` to install eggs.
-- `flitBuildHook` to build a wheel using `flit`.
-- `pipBuildHook` to build a wheel using `pip` and PEP 517. Note a build system
-  (e.g. `setuptools` or `flit`) should still be added as `nativeBuildInput`.
-- `pypaBuildHook` to build a wheel using
-  [`pypa/build`](https://pypa-build.readthedocs.io/en/latest/index.html) and
-  PEP 517/518. Note a build system (e.g. `setuptools` or `flit`) should still
-  be added as `nativeBuildInput`.
-- `pipInstallHook` to install wheels.
-- `pytestCheckHook` to run tests with `pytest`. See [example usage](#using-pytestcheckhook).
-- `pythonCatchConflictsHook` to check whether a Python package is not already existing.
-- `pythonImportsCheckHook` to check whether importing the listed modules works.
-- `pythonRelaxDepsHook` will relax Python dependencies restrictions for the package.
-  See [example usage](#using-pythonrelaxdepshook).
-- `pythonRemoveBinBytecode` to remove bytecode from the `/bin` folder.
-- `setuptoolsBuildHook` to build a wheel using `setuptools`.
-- `setuptoolsCheckHook` to run tests with `python setup.py test`.
-- `sphinxHook` to build documentation and manpages using Sphinx.
-- `venvShellHook` to source a Python 3 `venv` at the `venvDir` location. A
-  `venv` is created if it does not yet exist. `postVenvCreation` can be used to
-  to run commands only after venv is first created.
-- `wheelUnpackHook` to move a wheel to the correct folder so it can be installed
-  with the `pipInstallHook`.
-- `unittestCheckHook` will run tests with `python -m unittest discover`. See [example usage](#using-unittestcheckhook).
+So far we discussed how you can use Python on Nix, and how you can develop with
+it. We've looked at how you write expressions to package Python packages, and we
+looked at how you can create environments in which specified packages are
+available.
 
-### Development mode {#development-mode}
+At some point you'll likely have multiple packages which you would
+like to be able to use in different projects. In order to minimise unnecessary
+duplication we now look at how you can maintain a repository with your
+own packages. The important functions here are `import` and `callPackage`.
 
-Development or editable mode is supported. To develop Python packages
-`buildPythonPackage` has additional logic inside `shellPhase` to run `pip
-install -e . --prefix $TMPDIR/`for the package.
+### Including a derivation using `callPackage` {#including-a-derivation-using-callpackage}
 
-Warning: `shellPhase` is executed only if `setup.py` exists.
+Earlier we created a Python environment using `withPackages`, and included the
+`toolz` package via a `let` expression.
+Let's split the package definition from the environment definition.
 
-Given a `default.nix`:
+We first create a function that builds `toolz` in `~/path/to/toolz/release.nix`
 
 ```nix
-with import <nixpkgs> {};
+{ lib
+, buildPythonPackage
+}:
 
-pythonPackages.buildPythonPackage {
-  name = "myproject";
-  buildInputs = with pythonPackages; [ pyramid ];
+buildPythonPackage rec {
+  pname = "toolz";
+  version = "0.10.0";
+  format = "setuptools";
 
-  src = ./.;
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-CP3V73yWSArRHBLUct4hrNMjWZlvaaUlkpm1QP66RWA=";
+  };
+
+  meta = with lib; {
+    changelog = "https://github.com/pytoolz/toolz/releases/tag/${version}";
+    homepage = "https://github.com/pytoolz/toolz/";
+    description = "List processing tools and functional utilities";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ fridh ];
+  };
 }
 ```
 
-Running `nix-shell` with no arguments should give you the environment in which
-the package would be built with `nix-build`.
+It takes an argument `buildPythonPackage`. We now call this function using
+`callPackage` in the definition of our environment
 
-Shortcut to setup environments with C headers/libraries and Python packages:
+```nix
+with import <nixpkgs> {};
 
-```shell
-nix-shell -p pythonPackages.pyramid zlib libjpeg git
+( let
+    toolz = callPackage /path/to/toolz/release.nix {
+      buildPythonPackage = python310
+Packages.buildPythonPackage;
+    };
+  in python310.withPackages (ps: [
+    ps.numpy
+    toolz
+  ])
+).env
 ```
 
-Note: There is a boolean value `lib.inNixShell` set to `true` if nix-shell is invoked.
+Important to remember is that the Python version for which the package is made
+depends on the `python` derivation that is passed to `buildPythonPackage`. Nix
+tries to automatically pass arguments when possible, which is why generally you
+don't explicitly define which `python` derivation should be used. In the above
+example we use `buildPythonPackage` that is part of the set `python3Packages`,
+and in this case the `python3` interpreter is automatically used.
 
 ## FAQ {#faq}
 
