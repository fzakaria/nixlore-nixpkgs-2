From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python310Packages.manim: 0.16.0.post0 -> 0.17.2
Date: Tue, 24 Jan 2023 20:58:48 +0000
Message-ID: <212484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Currently tests fail with:
```
manim> pytestXdistHook
manim> pytestCheckPhase
manim> Executing pytestCheckPhase
manim> _XSERVTransmkdir: ERROR: euid != 0,directory /tmp/.X11-unix will not be created.
manim> ============================= test session starts ==============================
manim> platform linux -- Python 3.10.9, pytest-7.2.0, pluggy-1.0.0
manim> Manim Community v0.17.2
manim>
manim> INTERNALERROR> Traceback (most recent call last):
manim> INTERNALERROR>   File "/nix/store/z5pkmmsdg3bmb35pmsv4rjca1qi7dbnf-python3.10-pytest-7.2.0/lib/python3.10/site-packages/_pytest/main.py", line 268, in wrap_session
manim> INTERNALERROR>     config.hook.pytest_sessionstart(session=session)
manim> INTERNALERROR>   File "/nix/store/nfc23lmkaj5ypkazsrynh5w9isgdp2k5-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265, in __call__
manim> INTERNALERROR>     return self._hookexec(self.name, self.get_hookimpls(), kwargs, firstresult)
manim> INTERNALERROR>   File "/nix/store/nfc23lmkaj5ypkazsrynh5w9isgdp2k5-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80, in _hookexec
manim> INTERNALERROR>     return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
manim> INTERNALERROR>   File "/nix/store/nfc23lmkaj5ypkazsrynh5w9isgdp2k5-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 60, in _multicall
manim> INTERNALERROR>     return outcome.get_result()
manim> INTERNALERROR>   File "/nix/store/nfc23lmkaj5ypkazsrynh5w9isgdp2k5-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_result.py", line 60, in get_result
manim> INTERNALERROR>     raise ex[1].with_traceback(ex[2])
manim> INTERNALERROR>   File "/nix/store/nfc23lmkaj5ypkazsrynh5w9isgdp2k5-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39, in _multicall
manim> INTERNALERROR>     res = hook_impl.function(*args)
manim> INTERNALERROR>   File "/nix/store/z5pkmmsdg3bmb35pmsv4rjca1qi7dbnf-python3.10-pytest-7.2.0/lib/python3.10/site-packages/_pytest/terminal.py", line 720, in pytest_sessionstart
manim> INTERNALERROR>     lines = self.config.hook.pytest_report_header(
manim> INTERNALERROR>   File "/nix/store/z5pkmmsdg3bmb35pmsv4rjca1qi7dbnf-python3.10-pytest-7.2.0/lib/python3.10/site-packages/_pytest/config/compat.py", line 67, in fixed_hook
manim> INTERNALERROR>     return hook(**kw)
manim> INTERNALERROR>   File "/nix/store/nfc23lmkaj5ypkazsrynh5w9isgdp2k5-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265, in __call__
manim> INTERNALERROR>     return self._hookexec(self.name, self.get_hookimpls(), kwargs, firstresult)
manim> INTERNALERROR>   File "/nix/store/nfc23lmkaj5ypkazsrynh5w9isgdp2k5-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80, in _hookexec
manim> INTERNALERROR>     return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
manim> INTERNALERROR>   File "/nix/store/nfc23lmkaj5ypkazsrynh5w9isgdp2k5-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 60, in _multicall
manim> INTERNALERROR>     return outcome.get_result()
manim> INTERNALERROR>   File "/nix/store/nfc23lmkaj5ypkazsrynh5w9isgdp2k5-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_result.py", line 60, in get_result
manim> INTERNALERROR>     raise ex[1].with_traceback(ex[2])
manim> INTERNALERROR>   File "/nix/store/nfc23lmkaj5ypkazsrynh5w9isgdp2k5-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39, in _multicall
manim> INTERNALERROR>     res = hook_impl.function(*args)
manim> INTERNALERROR>   File "/build/source/conftest.py", line 38, in pytest_report_header
manim> INTERNALERROR>     ctx = moderngl.create_standalone_context()
manim> INTERNALERROR>   File "/nix/store/wyr3hfxnnv96zsd9r1a5jkyydhxbhn7j-python3.10-moderngl-5.7.4/lib/python3.10/site-packages/moderngl/context.py", line 2022, in create_standalone_context
manim> INTERNALERROR>     ctx.mglo, ctx.version_code = mgl.create_context(glversion=require, mode=mode, **settings)
manim> INTERNALERROR>   File "/nix/store/yi37ym4z4gxhrl2jnxzs36zaf9658vxm-python3.10-glcontext-2.3.7/lib/python3.10/site-packages/glcontext/__init__.py", line 90, in create
manim> INTERNALERROR>     return x11.create_context(**kwargs)
manim> INTERNALERROR> Exception: (standalone) glXChooseFBConfig failed
manim> /nix/store/chilfhdcsnmwjl7igrw26j1lrc0zar35-stdenv-linux/setup: line 1570: pop_var_context: head of shell_variables not a function context
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212484
base-commit: 4214cf8eb86114706bceeb88e4d56d0830ac9c3a
