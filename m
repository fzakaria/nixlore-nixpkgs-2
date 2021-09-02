From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jupyter macos: AttributeError: dlsym(RTLD_DEFAULT, GetMacOSStatusCommentString): symbol not found
Date: Thu, 02 Sep 2021 16:52:49 +0000
Message-ID: <136485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136485
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
dlsym(RTLD_DEFAULT, GetMacOSStatusCommentString): symbol not found

### Steps To Reproduce
I have this problem at (which was HEAD a few minutes ago)
```
8c0e53465c2 *   origin/master Merge pull request #136474 from waldheinz/etc-file-source-to-store
```
```
[nix-shell:~/data-analytics]$ jupyter --version
jupyter --version
jupyter core     : 4.7.1
jupyter-notebook : 6.4.3
qtconsole        : 5.1.1
ipython          : 7.24.1
ipykernel        : 5.5.5
jupyter client   : 6.1.12
jupyter lab      : not installed
nbconvert        : 6.0.7
ipywidgets       : 7.6.3
nbformat         : 5.1.3
traitlets        : 5.0.5
```
```
[nix-shell:~/data-analytics]$ jupyter-notebook 
jupyter-notebook 
Traceback (most recent call last):
  File "/nix/store/9qwb5cqwj56ab19kyk205b98l2im4wgi-python3.9-notebook-6.4.3/bin/.jupyter-notebook-wrapped", line 6, in <module>
    from notebook.notebookapp import main
  File "/nix/store/9qwb5cqwj56ab19kyk205b98l2im4wgi-python3.9-notebook-6.4.3/lib/python3.9/site-packages/notebook/notebookapp.py", line 81, in <module>
    from .services.contents.filemanager import FileContentsManager
  File "/nix/store/9qwb5cqwj56ab19kyk205b98l2im4wgi-python3.9-notebook-6.4.3/lib/python3.9/site-packages/notebook/services/contents/filemanager.py", line 17, in <module>
    from send2trash import send2trash
  File "/nix/store/binrgnllvpf4pildj3wriczyvihrh92z-python3.9-Send2Trash-1.5.0/lib/python3.9/site-packages/send2trash/__init__.py", line 12, in <module>
    from .plat_osx import send2trash
  File "/nix/store/binrgnllvpf4pildj3wriczyvihrh92z-python3.9-Send2Trash-1.5.0/lib/python3.9/site-packages/send2trash/plat_osx.py", line 17, in <module>
    GetMacOSStatusCommentString = Foundation.GetMacOSStatusCommentString
  File "/nix/store/amn854jw94m1cph654w91pfyvz5r5a6h-python3-3.9.6/lib/python3.9/ctypes/__init__.py", line 387, in __getattr__
    func = self.__getitem__(name)
  File "/nix/store/amn854jw94m1cph654w91pfyvz5r5a6h-python3-3.9.6/lib/python3.9/ctypes/__init__.py", line 392, in __getitem__
    func = self._FuncPtr((name_or_ordinal, self))
AttributeError: dlsym(RTLD_DEFAULT, GetMacOSStatusCommentString): symbol not found
```
Using
```
with import <nixpkgs> {};

let
  py = pkgs.python3;
in

stdenv.mkDerivation rec {
  name = "python-env";

  buildInputs = let
    py = pkgs.python3;
  in [
    py
    py.pkgs.matplotlib
    py.pkgs.pandas
    py.pkgs.numpy
    py.pkgs.jupyter
  ];

  shellHook = ''
  echo "using python: ${py.name}"
  '';

}
```
and
```
[nix-shell:~/data-analytics]$ jupyter-notebook 
```
### Expected behavior
A jupyter notebook should appear.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
```
System Software Overview:

  System Version:	macOS 11.5.1 (20G80)
  Kernel Version:	Darwin 20.6.0
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
dom@MacBook-Pro data-analytics % nix-shell -p nix-info --run "nix-info -m"
nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/b2b7irnx648iwz91smv0hk7gmhn9sipp-DarwinTools-1
  /nix/store/k83m68gphkk4iii7grz4n0h0j02qbrzg-nix-info
copying path '/nix/store/b2b7irnx648iwz91smv0hk7gmhn9sipp-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/k83m68gphkk4iii7grz4n0h0j02qbrzg-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(dom): `"nixpkgs-21.05pre278688.c0e88185200"`
 - nixpkgs: `/Users/dom/.nix-defexpr/channels/nixpkgs`
```
I don't know why it says macOS 10.16 - I am actually on 11.5.1

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136485
