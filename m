From: "cyber-murmel" <cyber-murmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `pkgsCross.aarch64-multiplatform.klipper` fails when cross compiling on x86_64
Date: Thu, 07 Sep 2023 21:42:48 +0000
Message-ID: <253914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253914
X-GitHub-Login: cyber-murmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. Save as `default.nix`
```nix
{ pkgs ? import
    (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/da5adce.tar.gz")
    { }
}:

pkgs.pkgsCross.aarch64-multiplatform.klipper

```
2. run `nix-build`

### Build log

#### Problem 1
```
building '/nix/store/ppyd9cxzg08wh0ybrccpirj4c842zcs7-klipper-aarch64-unknown-linux-gnu-unstable-2023-04-24.drv'...
unpacking sources
unpacking source archive /nix/store/xc0cg69yq7r6kj2azwpnnqkqg0g3i0i9-source
source root is source/klippy
patching sources
substituteStream(): WARNING: pattern '/usr/bin/env python2' doesn't match anything in file 'parsedump.py'
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
no Makefile or custom buildPhase, doing nothing
sh: gcc: not found
ERROR:root:Unable to build C code module (error=32512)
Traceback (most recent call last):
  File "/build/source/klippy/./chelper/__init__.py", line 309, in <module>
    get_ffi()
  File "/build/source/klippy/./chelper/__init__.py", line 275, in get_ffi
    do_build_code(cmd % (destlib, ' '.join(srcfiles)))
  File "/build/source/klippy/./chelper/__init__.py", line 251, in do_build_code
    raise Exception(msg)
Exception: Unable to build C code module (error=32512)
/nix/store/8s2l5yq2zzqkrx1hd6883rzzl379q68r-stdenv-linux/setup: line 146: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/ppyd9cxzg08wh0ybrccpirj4c842zcs7-klipper-aarch64-unknown-linux-gnu-unstable-2023-04-24.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR:root:Unable to build C code module (error=32512)
       > Traceback (most recent call last):
       >   File "/build/source/klippy/./chelper/__init__.py", line 309, in <module>
       >     get_ffi()
       >   File "/build/source/klippy/./chelper/__init__.py", line 275, in get_ffi
       >     do_build_code(cmd % (destlib, ' '.join(srcfiles)))
       >   File "/build/source/klippy/./chelper/__init__.py", line 251, in do_build_code
       >     raise Exception(msg)
       > Exception: Unable to build C code module (error=32512)
       > /nix/store/8s2l5yq2zzqkrx1hd6883rzzl379q68r-stdenv-linux/setup: line 146: pop_var_context: head of shell_variables not a function context
```
#### Problem 2
```
building '/nix/store/9j37l3b78div5qh009bnv7giif7idvfr-klipper-aarch64-unknown-linux-gnu-unstable-2023-04-24.drv'...
unpacking sources
unpacking source archive /nix/store/xc0cg69yq7r6kj2azwpnnqkqg0g3i0i9-source
source root is source/klippy
patching sources
substituteStream(): WARNING: pattern '/usr/bin/env python2' doesn't match anything in file 'parsedump.py'
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
no Makefile or custom buildPhase, doing nothing
Traceback (most recent call last):
  File "/build/source/klippy/./chelper/__init__.py", line 309, in <module>
    get_ffi()
  File "/build/source/klippy/./chelper/__init__.py", line 279, in get_ffi
    FFI_lib = FFI_main.dlopen(destlib)
  File "/nix/store/p4lis1rahl48mvvvkhfm7yn7y0zi73ih-python3-aarch64-unknown-linux-gnu-3.10.12-env/lib/python3.10/site-packages/cffi/api.py", line 150, in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
  File "/nix/store/p4lis1rahl48mvvvkhfm7yn7y0zi73ih-python3-aarch64-unknown-linux-gnu-3.10.12-env/lib/python3.10/site-packages/cffi/api.py", line 832, in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
  File "/nix/store/p4lis1rahl48mvvvkhfm7yn7y0zi73ih-python3-aarch64-unknown-linux-gnu-3.10.12-env/lib/python3.10/site-packages/cffi/api.py", line 827, in _load_backend_lib
    raise OSError(msg)
OSError: cannot load library '/build/source/klippy/chelper/c_helper.so': /build/source/klippy/chelper/c_helper.so: cannot open shared object file: No such file or directory.  Additionally, ctypes.util.find_library() did not manage to locate a library called '/build/source/klippy/chelper/c_helper.so'
/nix/store/8s2l5yq2zzqkrx1hd6883rzzl379q68r-stdenv-linux/setup: line 146: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/9j37l3b78div5qh009bnv7giif7idvfr-klipper-aarch64-unknown-linux-gnu-unstable-2023-04-24.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/build/source/klippy/./chelper/__init__.py", line 279, in get_ffi
       >     FFI_lib = FFI_main.dlopen(destlib)
       >   File "/nix/store/p4lis1rahl48mvvvkhfm7yn7y0zi73ih-python3-aarch64-unknown-linux-gnu-3.10.12-env/lib/python3.10/site-packages/cffi/api.py", line 150, in dlopen
       >     lib, function_cache = _make_ffi_library(self, name, flags)
       >   File "/nix/store/p4lis1rahl48mvvvkhfm7yn7y0zi73ih-python3-aarch64-unknown-linux-gnu-3.10.12-env/lib/python3.10/site-packages/cffi/api.py", line 832, in _make_ffi_library
       >     backendlib = _load_backend_lib(backend, libname, flags)
       >   File "/nix/store/p4lis1rahl48mvvvkhfm7yn7y0zi73ih-python3-aarch64-unknown-linux-gnu-3.10.12-env/lib/python3.10/site-packages/cffi/api.py", line 827, in _load_backend_lib
       >     raise OSError(msg)
       > OSError: cannot load library '/build/source/klippy/chelper/c_helper.so': /build/source/klippy/chelper/c_helper.so: cannot open shared object file: No such file or directory.  Additionally, ctypes.util.find_library() did not manage to locate a library called '/build/source/klippy/chelper/c_helper.so'
       > /nix/store/8s2l5yq2zzqkrx1hd6883rzzl379q68r-stdenv-linux/setup: line 146: pop_var_context: head of shell_variables not a function context
```
### Additional context

The first problem arises due to missing `gcc`.
This can be fixed by adding `buildPackages.stdenv.cc` to the `nativeBuildInputs`.
```nix
...


pkgs.pkgsCross.aarch64-multiplatform.klipper.overrideAttrs(old: {
  nativeBuildInputs = old.nativeBuildInputs ++ (with pkgs; [
    buildPackages.stdenv.cc
  ]);
})
```
The second problem - I think - is caused by the binary being compiled for aarch64 and trying to be loaded on the x86 machine.

On workaround it to ignore the failing python script, since this successfully builds the `c_helper.so`, but fails at loading it.
```nix
...

pkgs.pkgsCross.aarch64-multiplatform.klipper.overrideAttrs(old: {
  nativeBuildInputs = old.nativeBuildInputs ++ (with pkgs; [
    buildPackages.stdenv.cc
  ]);
  postBuild = ''
    python ./chelper/__init__.py || true
  '';
})
```
A better approach might be to patch away the offending file when cross compiling or something.

### Notify maintainers

@lovesegfault

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.47, NixOS, 23.05 (Stoat), 23.05.3023.74e5bdc5478e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - channels(marble): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253914
