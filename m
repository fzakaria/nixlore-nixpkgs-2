From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nuitka fails to compile standalone binaries due to libuuid.so
Date: Tue, 07 Dec 2021 19:06:28 +0000
Message-ID: <149432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149432
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Running with the `--standalone` option doesn't work

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a simple Python file (one `print()` statement ist enough)
2. Run `nuitka3 --standalone module.py`
3. Compilation fails

### Expected behavior
A standalone executable is created

### Output
```console
$ nuitka3 --standalone module.py 
Nuitka-Options:INFO: Used command line options: --standalone test.py
Nuitka:INFO: Starting Python compilation.
Nuitka-Plugins:INFO: implicit-imports: Implicit dependencies of module 'socket' added '_socket'.                                                                       
Nuitka-Plugins:INFO: implicit-imports: Implicit dependencies of module 'ctypes' added '_ctypes'.
Nuitka:INFO: Completed Python level compilation and optimization.                                                                                                      
Nuitka:INFO: Generating source code for C backend compiler.
Nuitka:INFO: Running data composer tool for optimal constant value handling.                                                                                           
Nuitka:INFO: Running C level backend compilation via Scons.
Nuitka-Scons:INFO: Backend C compiler: gcc (gcc).
Nuitka-Scons:WARNING: You are not using ccache.                                                                                                                        
Traceback (most recent call last):
  File "/nix/store/9y7ny5m3sp9v0f94l7jd8lhc4kr4w9ka-python3.9-Nuitka-0.6.14.5/lib/python3.9/site-packages/nuitka/__main__.py", line 185, in <module>
    main()
  File "/nix/store/9y7ny5m3sp9v0f94l7jd8lhc4kr4w9ka-python3.9-Nuitka-0.6.14.5/lib/python3.9/site-packages/nuitka/__main__.py", line 171, in main
    MainControl.main()
  File "/nix/store/9y7ny5m3sp9v0f94l7jd8lhc4kr4w9ka-python3.9-Nuitka-0.6.14.5/lib/python3.9/site-packages/nuitka/MainControl.py", line 756, in main
    addIncludedEntryPoints(Plugins.considerExtraDlls(dist_dir, module))
  File "/nix/store/9y7ny5m3sp9v0f94l7jd8lhc4kr4w9ka-python3.9-Nuitka-0.6.14.5/lib/python3.9/site-packages/nuitka/plugins/Plugins.py", line 354, in considerExtraDlls
    for extra_dll in plugin.considerExtraDlls(dist_dir, module):
  File "/nix/store/9y7ny5m3sp9v0f94l7jd8lhc4kr4w9ka-python3.9-Nuitka-0.6.14.5/lib/python3.9/site-packages/nuitka/plugins/standard/ImplicitImports.py", line 1262, in considerExtraDlls
    shutil.copy(uuid_dll_path, dist_dll_path)
  File "/nix/store/k0z9n599k02hab8qjjp3ljw065iwjcvg-python3-3.9.6/lib/python3.9/shutil.py", line 418, in copy
    copyfile(src, dst, follow_symlinks=follow_symlinks)
  File "/nix/store/k0z9n599k02hab8qjjp3ljw065iwjcvg-python3-3.9.6/lib/python3.9/shutil.py", line 264, in copyfile
    with open(src, 'rb') as fsrc, open(dst, 'wb') as fdst:
FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/hzzhpgm15ndvmwv4lq3zkp5nk40378mc-util-linux-2.37.2/lib/libuuid.so'
```
### Notify maintainers

*no maintainers listed*

### Metadata
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-22.05pre335501.c71f061c68b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3Packages.Nuitka
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/149432
