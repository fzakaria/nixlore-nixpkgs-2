From: "nasyxx" <nasyxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libgccjit: libatomic.a(init.o) has no symbols on macOS Big Sur
Date: Sat, 20 Mar 2021 05:24:59 +0000
Message-ID: <117010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117010
X-GitHub-Login: nasyxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

At the end of installing libgccjit on macOS big bur, these errors happened:
```
fatal error: install_name_tool: input file: ... is Mach-O dynamic shared library stub file and can't be changed
```
```
ranlib: file: /nix/store/35kaf2m5k5ncfqk7kw3dj1s89avbn1k6-libgccjit-10.2.0/lib/libatomic.a(init.o) has no symbols
----------------------------------------------------------------------
Libraries have been installed in:
   /nix/store/35kaf2m5k5ncfqk7kw3dj1s89avbn1k6-libgccjit-10.2.0/lib

If you ever happen to want to link against installed libraries
in a given directory, LIBDIR, you must either use libtool, and
specify the full pathname of the library, or use the `-LLIBDIR'
flag during linking and do at least one of the following:
   - add LIBDIR to the `DYLD_LIBRARY_PATH' environment variable
     during execution

See any operating system documentation about shared libraries for
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
make[5]: Nothing to be done for 'install-data-am'.
make[5]: Leaving directory '/private/tmp/nix-build-libgccjit-10.2.0.drv-0/build/x86_64-apple-darwin/libatomic'
make[4]: Leaving directory '/private/tmp/nix-build-libgccjit-10.2.0.drv-0/build/x86_64-apple-darwin/libatomic'
make[3]: Leaving directory '/private/tmp/nix-build-libgccjit-10.2.0.drv-0/build/x86_64-apple-darwin/libatomic'
make[2]: Leaving directory '/private/tmp/nix-build-libgccjit-10.2.0.drv-0/build/x86_64-apple-darwin/libatomic'
make[1]: Leaving directory '/private/tmp/nix-build-libgccjit-10.2.0.drv-0/build'
install_name_tool is /nix/store/735wv7z6lbn0p8ja60z8ln3g67rbpxxg-cctools-binutils-darwin-949.0.1/bin/install_name_tool
fatal error: install_name_tool: input file: /nix/store/35kaf2m5k5ncfqk7kw3dj1s89avbn1k6-libgccjit-10.2.0/lib/libgcc_ext.10.4.dylib is Mach-O dynamic shared library stub file and can't be changed
fatal error: install_name_tool: input file: /nix/store/35kaf2m5k5ncfqk7kw3dj1s89avbn1k6-libgccjit-10.2.0/lib/libgcc_ext.10.4.dylib is Mach-O dynamic shared library stub file and can't be changed
fatal error: install_name_tool: input file: /nix/store/35kaf2m5k5ncfqk7kw3dj1s89avbn1k6-libgccjit-10.2.0/lib/libgcc_ext.10.4.dylib is Mach-O dynamic shared library stub file and can't be changed
fatal error: install_name_tool: input file: /nix/store/35kaf2m5k5ncfqk7kw3dj1s89avbn1k6-libgccjit-10.2.0/lib/libgcc_ext.10.5.dylib is Mach-O dynamic shared library stub file and can't be changed
fatal error: install_name_tool: input file: /nix/store/35kaf2m5k5ncfqk7kw3dj1s89avbn1k6-libgccjit-10.2.0/lib/libgcc_ext.10.5.dylib is Mach-O dynamic shared library stub file and can't be changed
fatal error: install_name_tool: input file: /nix/store/35kaf2m5k5ncfqk7kw3dj1s89avbn1k6-libgccjit-10.2.0/lib/libgcc_ext.10.5.dylib is Mach-O dynamic shared library stub file and can't be changed
post-installation fixup
Moving /nix/store/35kaf2m5k5ncfqk7kw3dj1s89avbn1k6-libgccjit-10.2.0/share/info to /nix/store/ra98pwrzc26hjb1gzi5ls85xky97k414-libgccjit-10.2.0-info/share/info
rmdir: failed to remove '/nix/store/35kaf2m5k5ncfqk7kw3dj1s89avbn1k6-libgccjit-10.2.0/share': Directory not empty
Moving /nix/store/35kaf2m5k5ncfqk7kw3dj1s89avbn1k6-libgccjit-10.2.0/share/man to /nix/store/a6a9vnc6hfbdwxpqwcsh2ad9yg6wq0ck-libgccjit-10.2.0-man/share/man
rmdir: failed to remove '/nix/store/35kaf2m5k5ncfqk7kw3dj1s89avbn1k6-libgccjit-10.2.0/share': Directory not empty
patching script interpreter paths in /nix/store/35kaf2m5k5ncfqk7kw3dj1s89avbn1k6-libgccjit-10.2.0
gzipping man pages under /nix/store/a6a9vnc6hfbdwxpqwcsh2ad9yg6wq0ck-libgccjit-10.2.0-man/share/man/
patching script interpreter paths in /nix/store/a6a9vnc6hfbdwxpqwcsh2ad9yg6wq0ck-libgccjit-10.2.0-man
patching script interpreter paths in /nix/store/ra98pwrzc26hjb1gzi5ls85xky97k414-libgccjit-10.2.0-info
```
Although I am not sure if this will have an impact, it seems to cause this issue in my home-manager.

https://github.com/nix-community/home-manager/issues/1872

**Added**

Adding libgccjit to the env also produces this error.
```
> nix-env -iA nixpkgs.libgccjit
installing 'libgccjit-10.2.0'
building '/nix/store/px9h7rbx4bpd4wzbxgrkhsz7lxx9gzks-user-environment.drv'...
error: getting status of '/nix/store/35kaf2m5k5ncfqk7kw3dj1s89avbn1k6-libgccjit-10.2.0/lib/lib': Too many levels of symbolic links
error: builder for '/nix/store/px9h7rbx4bpd4wzbxgrkhsz7lxx9gzks-user-environment.drv' failed with exit code 1
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p libgccjit`

**Expected behavior**

libgccjit installed and home-manager switch succeeded.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.3.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210308_1c0e3e4`
 - channels(Nasy): `"home-manager, nasy-pynix, nixpkgs"`
 - nixpkgs: `/Users/Nasy/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117010
