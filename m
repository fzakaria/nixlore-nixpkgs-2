From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] qscintilla: fix build on darwin
Date: Mon, 13 Dec 2021 20:44:07 +0000
Message-ID: <150595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Per #71398, qscintilla is currently broken on darwin.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Mechanism of change
@lsix @peterhoeg

**Reorganize `qscintilla` packages to make qt5 the default and move the legacy version to `qscintilla-qt4`**:

1. Moves current `qscintilla` to `qscintilla-qt4` and drops its support for both `qt5` and `darwin`.
2. Makes current `qscintilla-qt5` the default for `qscintilla` and migrates to `libsForQt5`.
3. Moves current `qscintilla` python package to `qscintilla-qt4`.

**Upgrading qscintilla version**:

4. Update `qscintilla` to 2.13.1
5. Convert `qscintilla-qt5` to use `pyproject.toml` and ensure build on `darwin`.
6. Adjust derivations using `qscintilla` and `qt4` to specify `qscintilla-qt4`

###### Previous issues before patch was ready for review

~~Trying to build the current version leads to issues the following build problem on Darwin:~~
```
$ nix-build $NIXPKGS -A python3Packages.qscintilla-qt5
                               
this derivation will be built:
  /nix/store/g3rv06mv76dg46gcfk80gnr89d111jhr-python3.9-qscintilla-2.11.6.drv
building '/nix/store/g3rv06mv76dg46gcfk80gnr89d111jhr-python3.9-qscintilla-2.11.6.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
qtPreHook
unpacking sources
unpacking source archive /nix/store/v8297rqiv4wd1zyizwykwz74qbqd3dkz-QScintilla-2.11.6.tar.gz
source root is QScintilla-2.11.6
setting SOURCE_DATE_EPOCH to timestamp 1606139171 of file QScintilla-2.11.6/doc/html-Qt4Qt5/splitbar.png
patching sources
configuring
Configuring QScintilla 2.11.6...
QScintilla 2.11.6 is being used.
The QScintilla .sip files will be installed in
/nix/store/sl09w0ciwcsk74b89h1a13d5ni8dmpvz-python3.9-qscintilla-2.11.6/share/sip/PyQt5.
QScintilla will be installed in
/nix/store/sl09w0ciwcsk74b89h1a13d5ni8dmpvz-python3.9-qscintilla-2.11.6/lib/python3.9/site-packages/PyQt5.
PyQt 5.15.4 is being used.
Qt 5.12.10 is being used.
sip 4.19.25 is being used.
The sip executable is
/nix/store/n5l38hjfqhly3xzzvx83yyypfzx6lm90-python3.9-sip-4.19.25/bin/sip.
QScintilla is being built with 'protected' redefined as 'public'.
The PEP 484 stubs will be installed in
/nix/store/sl09w0ciwcsk74b89h1a13d5ni8dmpvz-python3.9-qscintilla-2.11.6/lib/python3.9/site-packages/PyQt5.
The QScintilla API file will be installed in
/nix/store/sl09w0ciwcsk74b89h1a13d5ni8dmpvz-python3.9-qscintilla-2.11.6/api/python3.9/api/python.
Generating the C++ source for the Qsci module...
Generating the .pro file for the Qsci module...
Generating the QScintilla API file...
Generating the top-level .pro file...
Generating the Makefiles...
Error: /nix/store/8mkvcnwm55ahy2lra5krhc1zxbicx6wx-qtbase-5.12.10-dev/bin/qmake
failed to create a Makefile from QScintilla.pro.
error: builder for '/nix/store/g3rv06mv76dg46gcfk80gnr89d111jhr-python3.9-qscintilla-2.11.6.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/sl09w0ciwcsk74b89h1a13d5ni8dmpvz-python3.9-qscintilla-2.11.6/lib/python3.9/site-packages/PyQt5.
       > The QScintilla API file will be installed in
       > /nix/store/sl09w0ciwcsk74b89h1a13d5ni8dmpvz-python3.9-qscintilla-2.11.6/api/python3.9/api/python.
       > Generating the C++ source for the Qsci module...
       > Generating the .pro file for the Qsci module...
       > Generating the QScintilla API file...
       > Generating the top-level .pro file...
       > Generating the Makefiles...
       > Error: /nix/store/8mkvcnwm55ahy2lra5krhc1zxbicx6wx-qtbase-5.12.10-dev/bin/qmake
       > failed to create a Makefile from QScintilla.pro.
       For full logs, run 'nix log /nix/store/g3rv06mv76dg46gcfk80gnr89d111jhr-python3.9-qscintilla-2.11.6.drv'.
```
~~The newest version of QScintilla drops support for Qt4. Unsure how to get past this `failed to create a Makefile from QScintilla.pro` error, I have tried updating to latest qscintilla. Accordingly, this draft PR performs a few tasks, none of them successfully.~~

~~The C portion of qscintilla still builds successfully on darwin. Unfortunately, in the move to pyproject, I am having trouble getting sip configured correctly. I've tried to patch in additional PyQt5 includes into the toml file, but the build still fails with the error `AttributeError: module 'sipbuild.api' has no attribute 'prepare_metadata_for_build_wheel'`, an issue I am not sure how to resolve:~~
```
$ nix-build $NIXPKGS -A python3Packages.qscintilla-qt5
                               
this derivation will be built:
  /nix/store/61fpap2s2lq2x567awvf7sgpsf3n5kx0-python3.9-qscintilla-2.13.1.drv
building '/nix/store/61fpap2s2lq2x567awvf7sgpsf3n5kx0-python3.9-qscintilla-2.13.1.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pip-build-hook
Using pipBuildPhase
Using pipShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
qtPreHook
unpacking sources
unpacking source archive /nix/store/ljszkfby50a4vzdqfhi7h4vwybjqmhzd-QScintilla_src-2.13.1.tar.gz
source root is QScintilla_src-2.13.1
setting SOURCE_DATE_EPOCH to timestamp 1634205963 of file QScintilla_src-2.13.1/doc/html/splitbar.png
patching sources
configuring
no configure script, doing nothing
building
Executing pipBuildPhase
Creating a wheel...
WARNING: The directory '/homeless-shelter/Library/Caches/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
Ignoring indexes: https://pypi.org/simple
Created temporary directory: /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/pip-ephem-wheel-cache-b0v6s6hl
Created temporary directory: /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/pip-req-tracker-xqcpiapv
Initialized build tracking at /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/pip-req-tracker-xqcpiapv
Created build tracker: /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/pip-req-tracker-xqcpiapv
Entered build tracker: /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/pip-req-tracker-xqcpiapv
Created temporary directory: /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/pip-wheel-j3qxbh8n
Processing /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/QScintilla_src-2.13.1/Python
  Created temporary directory: /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/pip-req-build-a51b2ng9
  DEPRECATION: A future pip version will change local packages to be built in-place without first copying to a temporary directory. We recommend you use --use-feature=in-tree-build to test your packages with this new behavior before it becomes the default.
   pip 21.3 will remove support for this functionality. You can find discussion regarding this at https://github.com/pypa/pip/issues/7555.
  Added file:///private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/QScintilla_src-2.13.1/Python to build tracker '/private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/pip-req-tracker-xqcpiapv'
    Created temporary directory: /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/pip-modern-metadata-vxclppiu
    Running command /nix/store/w8lqcsrwlwrvmchj46ph9880w9h4m50a-python3-3.9.6/bin/python3.9 /nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.py prepare_metadata_for_build_wheel /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/tmporbo4upf
    Traceback (most recent call last):
      File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.py", line 126, in prepare_metadata_for_build_wheel
        hook = backend.prepare_metadata_for_build_wheel
    AttributeError: module 'sipbuild.api' has no attribute 'prepare_metadata_for_build_wheel'

    During handling of the above exception, another exception occurred:

    Traceback (most recent call last):
      File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.py", line 280, in <module>
        main()
      File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.py", line 263, in main
        json_out['return_val'] = hook(**hook_input['kwargs'])
      File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.py", line 130, in prepare_metadata_for_build_wheel
        return _get_wheel_metadata_from_wheel(backend, metadata_directory,
      File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.py", line 159, in _get_wheel_metadata_from_wheel
        whl_basename = backend.build_wheel(metadata_directory, config_settings)
      File "/nix/store/drghjg1bsrxn6jc4m7n9xggk94jgb2qa-python3.9-sip-6.1.1/lib/python3.9/site-packages/sipbuild/api.py", line 51, in build_wheel
        project = AbstractProject.bootstrap('pep517')
      File "/nix/store/drghjg1bsrxn6jc4m7n9xggk94jgb2qa-python3.9-sip-6.1.1/lib/python3.9/site-packages/sipbuild/abstract_project.py", line 83, in bootstrap
        project.setup(pyproject, tool, tool_description)
      File "/nix/store/drghjg1bsrxn6jc4m7n9xggk94jgb2qa-python3.9-sip-6.1.1/lib/python3.9/site-packages/sipbuild/project.py", line 484, in setup
        self.apply_user_defaults(tool)
      File "project.py", line 47, in apply_user_defaults
        super().apply_user_defaults(tool)
      File "/nix/store/4gznpqar782bxly71y2dvqd4sd5a25rh-python3.9-pyqt-builder-1.10.1/lib/python3.9/site-packages/pyqtbuild/project.py", line 70, in apply_user_defaults
        super().apply_user_defaults(tool)
      File "/nix/store/drghjg1bsrxn6jc4m7n9xggk94jgb2qa-python3.9-sip-6.1.1/lib/python3.9/site-packages/sipbuild/project.py", line 230, in apply_user_defaults
        self.builder.apply_user_defaults(tool)
      File "/nix/store/4gznpqar782bxly71y2dvqd4sd5a25rh-python3.9-pyqt-builder-1.10.1/lib/python3.9/site-packages/pyqtbuild/builder.py", line 66, in apply_user_defaults
        raise PyProjectOptionException('qmake',
    sipbuild.pyproject.PyProjectOptionException
    Preparing wheel metadata ... error
WARNING: Discarding file:///private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/QScintilla_src-2.13.1/Python. Command errored out with exit status 1: /nix/store/w8lqcsrwlwrvmchj46ph9880w9h4m50a-python3-3.9.6/bin/python3.9 /nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.py prepare_metadata_for_build_wheel /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/tmporbo4upf Check the logs for full command output.
ERROR: Command errored out with exit status 1: /nix/store/w8lqcsrwlwrvmchj46ph9880w9h4m50a-python3-3.9.6/bin/python3.9 /nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.py prepare_metadata_for_build_wheel /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/tmporbo4upf Check the logs for full command output.
Exception information:
Traceback (most recent call last):
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/cli/base_command.py", line 180, in _main
    status = self.run(options, args)
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/cli/req_command.py", line 205, in wrapper
    return func(self, options, args)
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/commands/wheel.py", line 142, in run
    requirement_set = resolver.resolve(
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/resolution/resolvelib/resolver.py", line 103, in resolve
    r = self.factory.make_requirement_from_install_req(
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/resolution/resolvelib/factory.py", line 444, in make_requirement_from_install_req
    raise self._build_failures[ireq.link]
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/resolution/resolvelib/factory.py", line 200, in _make_candidate_from_link
    self._link_candidate_cache[link] = LinkCandidate(
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/resolution/resolvelib/candidates.py", line 306, in __init__
    super().__init__(
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/resolution/resolvelib/candidates.py", line 151, in __init__
    self.dist = self._prepare()
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/resolution/resolvelib/candidates.py", line 234, in _prepare
    dist = self._prepare_distribution()
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/resolution/resolvelib/candidates.py", line 317, in _prepare_distribution
    return self._factory.preparer.prepare_linked_requirement(
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/operations/prepare.py", line 508, in prepare_linked_requirement
    return self._prepare_linked_requirement(req, parallel_builds)
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/operations/prepare.py", line 570, in _prepare_linked_requirement
    dist = _get_prepared_distribution(
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/operations/prepare.py", line 60, in _get_prepared_distribution
    abstract_dist.prepare_distribution_metadata(finder, build_isolation)
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/distributions/sdist.py", line 36, in prepare_distribution_metadata
    self.req.prepare_metadata()
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/req/req_install.py", line 549, in prepare_metadata
    self.metadata_directory = self._generate_metadata()
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/req/req_install.py", line 534, in _generate_metadata
    return generate_metadata(
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/operations/build/metadata.py", line 31, in generate_metadata
    distinfo_dir = backend.prepare_metadata_for_build_wheel(
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_vendor/pep517/wrappers.py", line 184, in prepare_metadata_for_build_wheel
    return self._call_hook('prepare_metadata_for_build_wheel', {
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_vendor/pep517/wrappers.py", line 265, in _call_hook
    self._subprocess_runner(
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/utils/subprocess.py", line 274, in runner
    call_subprocess(
  File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/utils/subprocess.py", line 244, in call_subprocess
    raise InstallationSubprocessError(proc.returncode, command_desc)
pip._internal.exceptions.InstallationSubprocessError: Command errored out with exit status 1: /nix/store/w8lqcsrwlwrvmchj46ph9880w9h4m50a-python3-3.9.6/bin/python3.9 /nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.py prepare_metadata_for_build_wheel /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/tmporbo4upf Check the logs for full command output.
Removed file:///private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/QScintilla_src-2.13.1/Python from build tracker '/private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/pip-req-tracker-xqcpiapv'
Removed build tracker: '/private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/pip-req-tracker-xqcpiapv'
error: builder for '/nix/store/61fpap2s2lq2x567awvf7sgpsf3n5kx0-python3.9-qscintilla-2.13.1.drv' failed with exit code 1;
       last 10 log lines:
       >     return self._call_hook('prepare_metadata_for_build_wheel', {
       >   File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_vendor/pep517/wrappers.py", line 265, in _call_hook
       >     self._subprocess_runner(
       >   File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/utils/subprocess.py", line 274, in runner
       >     call_subprocess(
       >   File "/nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_internal/utils/subprocess.py", line 244, in call_subprocess
       >     raise InstallationSubprocessError(proc.returncode, command_desc)
       > pip._internal.exceptions.InstallationSubprocessError: Command errored out with exit status 1: /nix/store/w8lqcsrwlwrvmchj46ph9880w9h4m50a-python3-3.9.6/bin/python3.9 /nix/store/h5j6wymds31fgj0pdhfrdh27qhlw6d1v-python3.9-pip-21.1.3/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.py prepare_metadata_for_build_wheel /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/tmporbo4upf Check the logs for full command output.
       > Removed file:///private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/QScintilla_src-2.13.1/Python from build tracker '/private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/pip-req-tracker-xqcpiapv'
       > Removed build tracker: '/private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/pip-req-tracker-xqcpiapv'
       For full logs, run 'nix log /nix/store/61fpap2s2lq2x567awvf7sgpsf3n5kx0-python3.9-qscintilla-2.13.1.drv'.
```
Partially resolves: #71398

---
GitHub: https://github.com/NixOS/nixpkgs/pull/150595
base-commit: 0c8b2ce6c023e664d341e62d7f5cf4616a7e352d
