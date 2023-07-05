From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.meson-python: 0.12.1 -> 0.13.2, python311Packages.python-rtmidi: 1.4.9 -> 1.5.4, ledfx: 2.0.67 -> 2.0.69
Date: Wed, 05 Jul 2023 11:48:17 +0000
Message-ID: <240791.c1621601007@nixpkgs.nixlore.dev>
In-Reply-To: <240791@nixpkgs.nixlore.dev>
References: <240791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240791#issuecomment-1621601007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first group of failures is because they expect a specific darwin sdk framework to be present
```
>       assert name.group('plat') == PLATFORM
E       AssertionError: assert 'macosx_10_12_x86_64' == 'macosx_10_16_x86_64'
E         - macosx_10_16_x86_64
E         ?            ^
E         + macosx_10_12_x86_64
E         ?            ^
tests/test_wheel.py:182: AssertionError
```
We can substitute them with our version.

No idea what the other is about
```

_________________________ test_archflags_envvar[arm64] _________________________
package_purelib_and_platlib = PosixPath('/private/tmp/nix-build-python3.11-meson-python-0.13.2.drv-0/meson_python-0.13.2/tests/packages/purelib-and-platlib')
monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x103ef4e90>
tmp_path = PosixPath('/private/tmp/nix-build-python3.11-meson-python-0.13.2.drv-0/pytest-of-_nixbld1/pytest-0/test_archflags_envvar_arm64_0')
arch = 'arm64'
    @pytest.mark.skipif(platform.system() != 'Darwin', reason='macOS specific test')
    @pytest.mark.parametrize(('arch'), ['x86_64', 'arm64'])
    def test_archflags_envvar(package_purelib_and_platlib, monkeypatch, tmp_path, arch):
        monkeypatch.setenv('ARCHFLAGS', f'-arch {arch}')
>       filename = mesonpy.build_wheel(tmp_path)
/private/tmp/nix-build-python3.11-meson-python-0.13.2.drv-0/meson_python-0.13.2/tests/test_wheel.py:249: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/private/tmp/nix-build-python3.11-meson-python-0.13.2.drv-0/meson_python-0.13.2/mesonpy/__init__.py:1047: in wrapper
    return func(*args, **kwargs)
/private/tmp/nix-build-python3.11-meson-python-0.13.2.drv-0/meson_python-0.13.2/mesonpy/__init__.py:1111: in build_wheel
    with _project(config_settings) as project:
/nix/store/bdfd6syxs97xj8ask1ib4faf956lsjps-python3-3.11.4/lib/python3.11/contextlib.py:137: in __enter__
    return next(self.gen)
/private/tmp/nix-build-python3.11-meson-python-0.13.2.drv-0/meson_python-0.13.2/mesonpy/__init__.py:985: in _project
    with Project.with_temp_working_dir(
/nix/store/bdfd6syxs97xj8ask1ib4faf956lsjps-python3-3.11.4/lib/python3.11/contextlib.py:137: in __enter__
    return next(self.gen)
/private/tmp/nix-build-python3.11-meson-python-0.13.2.drv-0/meson_python-0.13.2/mesonpy/__init__.py:831: in with_temp_working_dir
    yield cls(source_dir, tmpdir, build_dir, meson_args, editable_verbose)
/private/tmp/nix-build-python3.11-meson-python-0.13.2.drv-0/meson_python-0.13.2/mesonpy/__init__.py:719: in __init__
    self._configure(reconfigure=reconfigure)
/private/tmp/nix-build-python3.11-meson-python-0.13.2.drv-0/meson_python-0.13.2/mesonpy/__init__.py:762: in _configure
    self._run(['meson', 'setup', *setup_args])
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
self = <mesonpy.Project object at 0x103962390>
cmd = ['meson', 'setup', '/private/tmp/nix-build-python3.11-meson-python-0.13.2.drv-0/meson_python-0.13.2/tests/packages/pur....13.2/tests/packages/purelib-and-platlib/.mesonpy-4otp_0t3/build', '-Dbuildtype=release', '-Db_ndebug=if-release', ...]
    def _run(self, cmd: Sequence[str]) -> None:
        """Invoke a subprocess."""
        # Flush the line to ensure that the log line with the executed
        # command line appears before the command output. Without it,
        # the lines appear in the wrong order in pip output.
        print('{cyan}{bold}+ {}{reset}'.format(' '.join(cmd), **_STYLES), flush=True)
        r = subprocess.run(cmd, cwd=self._build_dir)
        if r.returncode != 0:
>           raise SystemExit(r.returncode)
E           SystemExit: 1
/private/tmp/nix-build-python3.11-meson-python-0.13.2.drv-0/meson_python-0.13.2/mesonpy/__init__.py:741: SystemExit
----------------------------- Captured stdout call -----------------------------
+ meson setup /private/tmp/nix-build-python3.11-meson-python-0.13.2.drv-0/meson_python-0.13.2/tests/packages/purelib-and-platlib /private/tmp/nix-build-python3.11-meson-python-0.13.2.drv-0/meson_python-0.13.2/tests/packages/purelib-and-platlib/.mesonpy-4otp_0t3/build -Dbuildtype=release -Db_ndebug=if-release -Db_vscrt=md --cross-file /private/tmp/nix-build-python3.11-meson-python-0.13.2.drv-0/meson_python-0.13.2/tests/packages/purelib-and-platlib/.mesonpy-4otp_0t3/build/meson-python-cross-file.ini --native-file=/private/tmp/nix-build-python3.11-meson-python-0.13.2.drv-0/meson_python-0.13.2/tests/packages/purelib-and-platlib/.mesonpy-4otp_0t3/build/meson-python-native-file.ini
The Meson build system
Version: 1.1.1
Source dir: /private/tmp/nix-build-python3.11-meson-python-0.13.2.drv-0/meson_python-0.13.2/tests/packages/purelib-and-platlib
Build dir: /private/tmp/nix-build-python3.11-meson-python-0.13.2.drv-0/meson_python-0.13.2/tests/packages/purelib-and-platlib/.mesonpy-4otp_0t3/build
Build type: cross build
Project name: purelib-and-platlib
Project version: 1.0.0
../../meson.build:5:0: ERROR: Unable to get clang pre-processor defines:
Compiler stdout:
-----
Compiler stderr:
clang-11: error: cannot use 'cpp-output' output with multiple -arch options
-----
A full log can be found at /private/tmp/nix-build-python3.11-meson-python-0.13.2.drv-0/meson_python-0.13.2/tests/packages/purelib-and-platlib/.mesonpy-4otp_0t3/build/meson-logs/meson-log.txt
```
