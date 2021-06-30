From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: khal fails to build, fails on test
Date: Wed, 30 Jun 2021 08:13:44 +0000
Message-ID: <128751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128751
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Tried to install `khal` on Unstable but it failed.

**To Reproduce**
```console
$ nix-shell -p khal                                                                                              
this derivation will be built:
  /nix/store/mxp6y7wv9phc6s0xv63wzvznil6czxry-khal-0.10.3.drv
this path will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/c7bvfq3qjipjn6l8lzq45xz110h04vrm-bash-interactive-4.4-p23-dev
copying path '/nix/store/c7bvfq3qjipjn6l8lzq45xz110h04vrm-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
building '/nix/store/mxp6y7wv9phc6s0xv63wzvznil6czxry-khal-0.10.3.drv'...
bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
unpacking sources
unpacking source archive /nix/store/mqnrcdq3q9cqhcddk95n1p6d2571grkw-khal-0.10.3.tar.gz
source root is khal-0.10.3
setting SOURCE_DATE_EPOCH to timestamp 1619543681 of file khal-0.10.3/setup.cfg
patching sources
applying patch /nix/store/kx4w7laz6zhckij309srlmz2cfa28j2q-skip-broken-test.patch
patching file tests/cli_test.py
patching file tests/ui/test_editor.py
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/khal
copying khal/__init__.py -> build/lib/khal
copying khal/__main__.py -> build/lib/khal
copying khal/calendar_display.py -> build/lib/khal
copying khal/cli.py -> build/lib/khal
copying khal/configwizard.py -> build/lib/khal
copying khal/controllers.py -> build/lib/khal
copying khal/exceptions.py -> build/lib/khal
copying khal/icalendar.py -> build/lib/khal
copying khal/parse_datetime.py -> build/lib/khal
copying khal/terminal.py -> build/lib/khal
copying khal/utils.py -> build/lib/khal
copying khal/version.py -> build/lib/khal
creating build/lib/khal/ui
copying khal/ui/__init__.py -> build/lib/khal/ui
copying khal/ui/base.py -> build/lib/khal/ui
copying khal/ui/calendarwidget.py -> build/lib/khal/ui
copying khal/ui/colors.py -> build/lib/khal/ui
copying khal/ui/editor.py -> build/lib/khal/ui
copying khal/ui/widgets.py -> build/lib/khal/ui
creating build/lib/khal/khalendar
copying khal/khalendar/__init__.py -> build/lib/khal/khalendar
copying khal/khalendar/backend.py -> build/lib/khal/khalendar
copying khal/khalendar/event.py -> build/lib/khal/khalendar
copying khal/khalendar/exceptions.py -> build/lib/khal/khalendar
copying khal/khalendar/khalendar.py -> build/lib/khal/khalendar
copying khal/khalendar/vdir.py -> build/lib/khal/khalendar
creating build/lib/khal/settings
copying khal/settings/__init__.py -> build/lib/khal/settings
copying khal/settings/exceptions.py -> build/lib/khal/settings
copying khal/settings/settings.py -> build/lib/khal/settings
copying khal/settings/utils.py -> build/lib/khal/settings
copying khal/settings/khal.spec -> build/lib/khal/settings
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/khal
copying build/lib/khal/__init__.py -> build/bdist.linux-x86_64/wheel/khal
copying build/lib/khal/__main__.py -> build/bdist.linux-x86_64/wheel/khal
copying build/lib/khal/calendar_display.py -> build/bdist.linux-x86_64/wheel/khal
copying build/lib/khal/cli.py -> build/bdist.linux-x86_64/wheel/khal
copying build/lib/khal/configwizard.py -> build/bdist.linux-x86_64/wheel/khal
copying build/lib/khal/controllers.py -> build/bdist.linux-x86_64/wheel/khal
copying build/lib/khal/exceptions.py -> build/bdist.linux-x86_64/wheel/khal
copying build/lib/khal/icalendar.py -> build/bdist.linux-x86_64/wheel/khal
copying build/lib/khal/parse_datetime.py -> build/bdist.linux-x86_64/wheel/khal
copying build/lib/khal/terminal.py -> build/bdist.linux-x86_64/wheel/khal
copying build/lib/khal/utils.py -> build/bdist.linux-x86_64/wheel/khal
copying build/lib/khal/version.py -> build/bdist.linux-x86_64/wheel/khal
creating build/bdist.linux-x86_64/wheel/khal/ui
copying build/lib/khal/ui/__init__.py -> build/bdist.linux-x86_64/wheel/khal/ui
copying build/lib/khal/ui/base.py -> build/bdist.linux-x86_64/wheel/khal/ui
copying build/lib/khal/ui/calendarwidget.py -> build/bdist.linux-x86_64/wheel/khal/ui
copying build/lib/khal/ui/colors.py -> build/bdist.linux-x86_64/wheel/khal/ui
copying build/lib/khal/ui/editor.py -> build/bdist.linux-x86_64/wheel/khal/ui
copying build/lib/khal/ui/widgets.py -> build/bdist.linux-x86_64/wheel/khal/ui
creating build/bdist.linux-x86_64/wheel/khal/khalendar
copying build/lib/khal/khalendar/__init__.py -> build/bdist.linux-x86_64/wheel/khal/khalendar
copying build/lib/khal/khalendar/backend.py -> build/bdist.linux-x86_64/wheel/khal/khalendar
copying build/lib/khal/khalendar/event.py -> build/bdist.linux-x86_64/wheel/khal/khalendar
copying build/lib/khal/khalendar/exceptions.py -> build/bdist.linux-x86_64/wheel/khal/khalendar
copying build/lib/khal/khalendar/khalendar.py -> build/bdist.linux-x86_64/wheel/khal/khalendar
copying build/lib/khal/khalendar/vdir.py -> build/bdist.linux-x86_64/wheel/khal/khalendar
creating build/bdist.linux-x86_64/wheel/khal/settings
copying build/lib/khal/settings/__init__.py -> build/bdist.linux-x86_64/wheel/khal/settings
copying build/lib/khal/settings/exceptions.py -> build/bdist.linux-x86_64/wheel/khal/settings
copying build/lib/khal/settings/settings.py -> build/bdist.linux-x86_64/wheel/khal/settings
copying build/lib/khal/settings/utils.py -> build/bdist.linux-x86_64/wheel/khal/settings
copying build/lib/khal/settings/khal.spec -> build/bdist.linux-x86_64/wheel/khal/settings
running install_egg_info
running egg_info
writing khal.egg-info/PKG-INFO
writing dependency_links to khal.egg-info/dependency_links.txt
writing entry points to khal.egg-info/entry_points.txt
writing requirements to khal.egg-info/requires.txt
writing top-level names to khal.egg-info/top_level.txt
reading manifest file 'khal.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching 'CONTRIBUTING.txt'
writing manifest file 'khal.egg-info/SOURCES.txt'
Copying khal.egg-info to build/bdist.linux-x86_64/wheel/khal-0.10.3-py3.8.egg-info
running install_scripts
adding license file "COPYING" (matched pattern "COPYING*")
adding license file "AUTHORS.txt" (matched pattern "AUTHORS*")
creating build/bdist.linux-x86_64/wheel/khal-0.10.3.dist-info/WHEEL
creating 'dist/khal-0.10.3-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'khal/__init__.py'
adding 'khal/__main__.py'
adding 'khal/calendar_display.py'
adding 'khal/cli.py'
adding 'khal/configwizard.py'
adding 'khal/controllers.py'
adding 'khal/exceptions.py'
adding 'khal/icalendar.py'
adding 'khal/parse_datetime.py'
adding 'khal/terminal.py'
adding 'khal/utils.py'
adding 'khal/version.py'
adding 'khal/khalendar/__init__.py'
adding 'khal/khalendar/backend.py'
adding 'khal/khalendar/event.py'
adding 'khal/khalendar/exceptions.py'
adding 'khal/khalendar/khalendar.py'
adding 'khal/khalendar/vdir.py'
adding 'khal/settings/__init__.py'
adding 'khal/settings/exceptions.py'
adding 'khal/settings/khal.spec'
adding 'khal/settings/settings.py'
adding 'khal/settings/utils.py'
adding 'khal/ui/__init__.py'
adding 'khal/ui/base.py'
adding 'khal/ui/calendarwidget.py'
adding 'khal/ui/colors.py'
adding 'khal/ui/editor.py'
adding 'khal/ui/widgets.py'
adding 'khal-0.10.3.dist-info/AUTHORS.txt'
adding 'khal-0.10.3.dist-info/COPYING'
adding 'khal-0.10.3.dist-info/METADATA'
adding 'khal-0.10.3.dist-info/WHEEL'
adding 'khal-0.10.3.dist-info/entry_points.txt'
adding 'khal-0.10.3.dist-info/top_level.txt'
adding 'khal-0.10.3.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/khal-0.10.3/dist /build/khal-0.10.3
Processing ./khal-0.10.3-py3-none-any.whl
Requirement already satisfied: click>=3.2 in /nix/store/s6a73ssai10wpz50nnk2cy3k48wydl05-python3.8-click-8.0.1/lib/python3.8/site-packages (from khal==0.10.3) (8.0.1)
Requirement already satisfied: tzlocal>=1.0 in /nix/store/k70qkvga96fa1sh3r0cxdnb6yshiwwzr-python3.8-tzlocal-2.1/lib/python3.8/site-packages (from khal==0.10.3) (2.1)
Requirement already satisfied: configobj in /nix/store/38wqwvifir6fqqwiikj0hvw97maz4160-python3.8-configobj-5.0.6/lib/python3.8/site-packages (from khal==0.10.3) (5.0.6)
Requirement already satisfied: python-dateutil in /nix/store/y50zrnj1qw00q49l8hs6rijan0j6g3cf-python3.8-python-dateutil-2.8.1/lib/python3.8/site-packages (from khal==0.10.3) (2.8.1)
Requirement already satisfied: pytz in /nix/store/kb9rlnpfpjvhcs107wpvz0d33qksc0an-python3.8-pytz-2021.1/lib/python3.8/site-packages (from khal==0.10.3) (2021.1)
Requirement already satisfied: urwid>=1.3.0 in /nix/store/gl2m5lq66v9wqp5qcv9p9wf75h0f30qg-python3.8-urwid-2.1.2/lib/python3.8/site-packages (from khal==0.10.3) (2.1.2)
Requirement already satisfied: pyxdg in /nix/store/w0wdr9big39vcpbcs5d25igzibg7kj14-python3.8-pyxdg-0.27/lib/python3.8/site-packages (from khal==0.10.3) (0.27)
Requirement already satisfied: click-log>=0.2.0 in /nix/store/z5fg5kn3kkxdx6al2f79dm18xfllr347-python3.8-click-log-0.3.2/lib/python3.8/site-packages (from khal==0.10.3) (0.3.2)
Requirement already satisfied: atomicwrites>=0.1.7 in /nix/store/w00fqgxdi9x1zkmv7zqr59lrnwaq819l-python3.8-atomicwrites-1.4.0/lib/python3.8/site-packages (from khal==0.10.3) (1.4.0)
Requirement already satisfied: icalendar>=4.0.3 in /nix/store/kv5h28j4iik1324rscjiir7gqs3sb6h1-python3.8-icalendar-4.0.7/lib/python3.8/site-packages (from khal==0.10.3) (4.0.7)
Requirement already satisfied: six in /nix/store/zn4haxpv5j9ilccvw7vxxwbfb84vhl5i-python3.8-six-1.16.0/lib/python3.8/site-packages (from configobj->khal==0.10.3) (1.16.0)
Installing collected packages: khal
Successfully installed khal-0.10.3
/build/khal-0.10.3
make: Entering directory '/build/khal-0.10.3/doc'
sphinx-build -b man -d build/doctrees   source build/man
Running Sphinx v4.0.2
making output directory... done
loading intersphinx inventory from http://docs.python.org/objects.inv...
WARNING: failed to reach any of the inventories with the following issues:
intersphinx inventory 'http://docs.python.org/objects.inv' not fetchable due to <class 'requests.exceptions.ConnectionError'>: HTTPConnectionPool(host='docs.python.org', port=80): Max retries exceeded with url: /objects.inv (Caused by NewConnectionError('<urllib3.connection.HTTPConnection object at 0x7fffe7b547c0>: Failed to establish a new connection: [Errno -2] Name or service not known'))
building [mo]: targets for 0 po files that are out of date
building [man]: all manpages
updating environment: [new config] 40 added, 0 changed, 0 removed
reading sources... [100%] usage                                                
looking for now-outdated files... none found
pickling environment... done
checking consistency... /build/khal-0.10.3/doc/source/man.rst: WARNING: document isn't included in any toctree
done
writing... khal.1 { usage configure standards faq license } /build/khal-0.10.3/doc/source/usage.rst:53: WARNING: unknown option: --color
/build/khal-0.10.3/doc/source/usage.rst:53: WARNING: unknown option: --color
/build/khal-0.10.3/doc/source/usage.rst:398: WARNING: unknown option: --interactive
/build/khal-0.10.3/doc/source/usage.rst:398: WARNING: unknown option: -i
/build/khal-0.10.3/doc/source/configure.rst:17: WARNING: unknown option: -c
path/to/config
done
build succeeded, 7 warnings.

The manual pages are in build/man.

Build finished. The manual pages are in build/man.
make: Leaving directory '/build/khal-0.10.3/doc'
Finished executing pipInstallPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4hfdvfv3rk7sy6zfzip7qvpnmx830aw7-khal-0.10.3
gzipping man pages under /nix/store/4hfdvfv3rk7sy6zfzip7qvpnmx830aw7-khal-0.10.3/share/man/
strip is /nix/store/aigvlxh2aqjqd1wcnk1dr8cjml6dq846-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4hfdvfv3rk7sy6zfzip7qvpnmx830aw7-khal-0.10.3/lib  /nix/store/4hfdvfv3rk7sy6zfzip7qvpnmx830aw7-khal-0.10.3/bin 
patching script interpreter paths in /nix/store/4hfdvfv3rk7sy6zfzip7qvpnmx830aw7-khal-0.10.3
checking for references to /build/ in /nix/store/4hfdvfv3rk7sy6zfzip7qvpnmx830aw7-khal-0.10.3...
Rewriting #!/nix/store/2nhfiak8a30vw67mxksc2kdb69np2jcw-python3-3.8.9/bin/python3.8 to #!/nix/store/2nhfiak8a30vw67mxksc2kdb69np2jcw-python3-3.8.9
wrapping `/nix/store/4hfdvfv3rk7sy6zfzip7qvpnmx830aw7-khal-0.10.3/bin/ikhal'...
Rewriting #!/nix/store/2nhfiak8a30vw67mxksc2kdb69np2jcw-python3-3.8.9/bin/python3.8 to #!/nix/store/2nhfiak8a30vw67mxksc2kdb69np2jcw-python3-3.8.9
wrapping `/nix/store/4hfdvfv3rk7sy6zfzip7qvpnmx830aw7-khal-0.10.3/bin/khal'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
============================= test session starts ==============================
platform linux -- Python 3.8.9, pytest-6.2.4, py-1.10.0, pluggy-0.13.1
rootdir: /build/khal-0.10.3
collected 301 items / 12 deselected / 289 selected                             

tests/backend_test.py ...........................                        [  9%]
tests/cal_display_test.py .......                                        [ 11%]
tests/cli_test.py .............X.........s...F...........                [ 25%]
tests/configwizard_test.py .                                             [ 25%]
tests/controller_test.py ............                                    [ 29%]
tests/event_test.py .................................................... [ 47%]
                                                                         [ 47%]
tests/icalendar_test.py .....                                            [ 49%]
tests/khalendar_test.py .......................                          [ 57%]
tests/khalendar_utils_test.py .........................................  [ 71%]
tests/parse_datetime_test.py ........................................... [ 86%]
....                                                                     [ 87%]
tests/settings_test.py ...........                                       [ 91%]
tests/terminal_test.py ...                                               [ 92%]
tests/utils_test.py .......                                              [ 95%]
tests/vdir_test.py X..                                                   [ 96%]
tests/vtimezone_test.py ...                                              [ 97%]
tests/ui/test_calendarwidget.py ...                                      [ 98%]
tests/ui/test_editor.py s...                                             [ 99%]
tests/ui/test_widgets.py .                                               [100%]

=================================== FAILURES ===================================
____________________________ test_print_ics_command ____________________________

runner = <tests.cli_test.CustomCliRunner object at 0x7fffe8416970>

    def test_print_ics_command(runner):
        runner = runner()
        # Input is empty and loading from stdin
        result = runner.invoke(main_khal, ['printics', '-'])
        assert result.exception
    
        # Non existing file
        result = runner.invoke(main_khal, ['printics', 'nonexisting_file'])
        assert result.exception
>       assert (
            'Error: Invalid value for \'ics\': Could not open file: ' in result.output or
            'Error: Invalid value for \'[ICS]\': Could not open file:'
            in result.output or
            'Error: Invalid value for \'ics\': Could not open file: ' in result.output or
            'Error: Invalid value for \'[ICS]\': Could not open file:'
            in result.output)
E       assert ("Error: Invalid value for 'ics': Could not open file: " in "Usage: cli printics [OPTIONS] [ICS]\nTry 'cli printics --help' for help.\n\nError: Invalid value for '[ICS]': 'nonexisting_file': No such file or directory\n" or "Error: Invalid value for '[ICS]': Could not open file:" in "Usage: cli printics [OPTIONS] [ICS]\nTry 'cli printics --help' for help.\n\nError: Invalid value for '[ICS]': 'nonexisting_file': No such file or directory\n" or "Error: Invalid value for 'ics': Could not open file: " in "Usage: cli printics [OPTIONS] [ICS]\nTry 'cli printics --help' for help.\n\nError: Invalid value for '[ICS]': 'nonexisting_file': No such file or directory\n" or "Error: Invalid value for '[ICS]': Could not open file:" in "Usage: cli printics [OPTIONS] [ICS]\nTry 'cli printics --help' for help.\n\nError: Invalid value for '[ICS]': 'nonexisting_file': No such file or directory\n")
E        +  where "Usage: cli printics [OPTIONS] [ICS]\nTry 'cli printics --help' for help.\n\nError: Invalid value for '[ICS]': 'nonexisting_file': No such file or directory\n" = <Result SystemExit(2)>.output
E        +  and   "Usage: cli printics [OPTIONS] [ICS]\nTry 'cli printics --help' for help.\n\nError: Invalid value for '[ICS]': 'nonexisting_file': No such file or directory\n" = <Result SystemExit(2)>.output
E        +  and   "Usage: cli printics [OPTIONS] [ICS]\nTry 'cli printics --help' for help.\n\nError: Invalid value for '[ICS]': 'nonexisting_file': No such file or directory\n" = <Result SystemExit(2)>.output
E        +  and   "Usage: cli printics [OPTIONS] [ICS]\nTry 'cli printics --help' for help.\n\nError: Invalid value for '[ICS]': 'nonexisting_file': No such file or directory\n" = <Result SystemExit(2)>.output

tests/cli_test.py:674: AssertionError
=========================== short test summary info ============================
FAILED tests/cli_test.py::test_print_ics_command - assert ("Error: Invalid va...
====== 1 failed, 284 passed, 2 skipped, 12 deselected, 2 xpassed in 3.68s ======
error: builder for '/nix/store/mxp6y7wv9phc6s0xv63wzvznil6czxry-khal-0.10.3.drv' failed with exit code 1;
       last 10 log lines:
       > E       assert ("Error: Invalid value for 'ics': Could not open file: " in "Usage: cli printics [OPTIONS] [ICS]\nTry 'cli printics --help' for help.\n\nError: Invalid value for '[ICS]': 'nonexisting_file': No such file or directory\n" or "Error: Invalid value for '[ICS]': Could not open file:" in "Usage: cli printics [OPTIONS] [ICS]\nTry 'cli printics --help' for help.\n\nError: Invalid value for '[ICS]': 'nonexisting_file': No such file or directory\n" or "Error: Invalid value for 'ics': Could not open file: " in "Usage: cli printics [OPTIONS] [ICS]\nTry 'cli printics --help' for help.\n\nError: Invalid value for '[ICS]': 'nonexisting_file': No such file or directory\n" or "Error: Invalid value for '[ICS]': Could not open file:" in "Usage: cli printics [OPTIONS] [ICS]\nTry 'cli printics --help' for help.\n\nError: Invalid value for '[ICS]': 'nonexisting_file': No such file or directory\n")
       > E        +  where "Usage: cli printics [OPTIONS] [ICS]\nTry 'cli printics --help' for help.\n\nError: Invalid value for '[ICS]': 'nonexisting_file': No such file or directory\n" = <Result SystemExit(2)>.output
       > E        +  and   "Usage: cli printics [OPTIONS] [ICS]\nTry 'cli printics --help' for help.\n\nError: Invalid value for '[ICS]': 'nonexisting_file': No such file or directory\n" = <Result SystemExit(2)>.output
       > E        +  and   "Usage: cli printics [OPTIONS] [ICS]\nTry 'cli printics --help' for help.\n\nError: Invalid value for '[ICS]': 'nonexisting_file': No such file or directory\n" = <Result SystemExit(2)>.output
       > E        +  and   "Usage: cli printics [OPTIONS] [ICS]\nTry 'cli printics --help' for help.\n\nError: Invalid value for '[ICS]': 'nonexisting_file': No such file or directory\n" = <Result SystemExit(2)>.output
       >
       > tests/cli_test.py:674: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/cli_test.py::test_print_ics_command - assert ("Error: Invalid va...
       > ====== 1 failed, 284 passed, 2 skipped, 12 deselected, 2 xpassed in 3.68s ======
```
**Expected behavior**
A clear and concise description of what you expected to happen.

**Additional context**
I can see there's a Nix file about skipping some test(s), but I don't know what it does.

**Notify maintainers**

@gebner

**Metadata**
```console
$ nix-shell -p nix-info --run "nix-info -m"                                                                      
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.9-zen1, NixOS, 21.11pre299299.3a8d7958a61 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos-21.11pre299299.3a8d7958a61, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128751
