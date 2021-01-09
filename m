From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python3x vs Python3xFull # interpreter does not know about replaced/stripped pacakges of minimal python called pkgs.python38
Date: Sat, 09 Jan 2021 09:52:56 +0000
Message-ID: <108840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108840
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`pkgs.python3[8]` has been cut by [certain packages](https://github.com/NixOS/nixpkgs/pull/19309) but the interpreter itself is not aware of that
- This is greatly confusioning (since some [time](https://github.com/NixOS/nixpkgs/issues/19255)) and can lead easily to bugs (which are not adequate to test in test automation processes if the interpreter returns wrong results)

To use nixpkgs effectivly and e.g. in combination with tools like mach-nix or withJupyter it is importend that the pyton interprteter knows what packages are droped and which not.

**Additional context**
This issue is not about how to intall `pkgs.python38.Packages.tkinter` to the minimal python version named `pkgs.python38` in `nixos-20.09`/`nixpkgs-unstable`

**To Reproduce**
In `NixOS`/`nixpkgs`
`pkgs = import (fetchTarball https://github.com/nixos/nixpkgs/archive/nixos-20.09.tar.gz) {}  # "rev": "502845c3e31ef3de0e424f3fcb09217df2ce6df6" `

`nix-shell -p python38 --run "python -c 'import tkinter; print(tkinter.__name__) ; print(tkinter.__version__) '" `
fails with:
```
3.8.5 (default, Jul 20 2020, 13:26:22) 
[GCC 9.3.0]
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/v72cj06nk69cynckz2s12rhar25k1h7v-python3-3.8.5/lib/python3.8/tkinter/__init__.py", line 36, in <module>
    import _tkinter # If this fails your Python may not be configured for Tk
ModuleNotFoundError: No module named '_tkinter'
```
but querying python (here `pkgs.python38`) about tkinter would give the answer that the package is installed:
```
print( help('modules tkinter') )

Here is a list of modules whose name or summary contains 'tkinter'.
If there are any, enter a module name to get more help.

idlelib.calltip_w - A call-tip window class for Tkinter/IDLE.
idlelib.config_key - Dialog for building Tkinter accelerator key bindings
idlelib.idle_test.mock_tk - Classes that replace tkinter gui objects used by an object being tested.
idlelib.multicall - MultiCall - a class which inherits its methods from a Tkinter widget (Text, for
tkinter - Wrapper functions for Tcl/Tk.
```
**Expected behavior**
- the minimal python packge - currently named `pkgs.python38` - would have an interpreter at is aware of which packges have been striped off
- `pkgs.python38` should reference to an python interpreter that most equivalent to the `original Python[38]` https://www.python.org/

**Notify maintainers**
@fridh

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
- python38
- python38Full
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108840
