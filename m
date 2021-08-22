From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pynacl: doesn't cross-compile
Date: Sun, 22 Aug 2021 01:04:53 +0000
Message-ID: <135149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135149
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The package python3Packages.pynacl can't be cross compiled to other architectures, tested: raspberry-pi and aarch-multiplatform

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build nixpkgs#pkgsCross.raspberryPi.python3Packages.pynacl`

### Expected behavior
It should be compiled.

### Screenshots
```
$ nix build nixpkgs#pkgsCross.raspberryPi.python3Packages.pynacl
error: builder for '/nix/store/vs3s6kmri734axcxcf9pk90ccd1vrpb8-python3.9-pynacl-1.4.0-armv6l-unknown-linux-gnueabihf.drv' failed with exit code 1;
       last 10 log lines:
       >     add_cffi_module(dist, cffi_module)
       >   File "/nix/store/bvwj3jd0ddnjm0lv12smkb16dz4c5rvc-python3.9-cffi-1.14.5-armv6l-unknown-linux-gnueabihf/lib/python3.9/site-packages/cffi/setuptools_ext.py", line 49, in add_cffi_module
       >     execfile(build_file_name, mod_vars)
       >   File "/nix/store/bvwj3jd0ddnjm0lv12smkb16dz4c5rvc-python3.9-cffi-1.14.5-armv6l-unknown-linux-gnueabihf/lib/python3.9/site-packages/cffi/setuptools_ext.py", line 25, in execfile
       >     exec(code, glob, glob)
       >   File "src/bindings/build.py", line 36, in <module>
       >     ffi = FFI()
       >   File "/nix/store/bvwj3jd0ddnjm0lv12smkb16dz4c5rvc-python3.9-cffi-1.14.5-armv6l-unknown-linux-gnueabihf/lib/python3.9/site-packages/cffi/api.py", line 48, in __init__
       >     import _cffi_backend as backend
       > ModuleNotFoundError: No module named '_cffi_backend'
       For full logs, run 'nix log /nix/store/vs3s6kmri734axcxcf9pk90ccd1vrpb8-python3.9-pynacl-1.4.0-armv6l-unknown-linux-gnueabihf.drv'.
```
### Additional context
This doesn't seem to a nix-only problem, but still influenced by nix.

Doesn't compile on arm: https://github.com/pyca/pynacl/issues/654
AIX: https://github.com/pyca/pynacl/issues/555
Some missing support for aarch64: https://github.com/pyca/pynacl/issues/601
Doesn't compile via qemu for arm32v7 and arm64v8: https://github.com/pyca/pynacl/issues/553

The error I'm having doesn't seem to show up anywhere else though. And a few of those threads also post work arounds.

### Notify maintainers

There is no maintainer.

### System Information
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/xq77wmzk8d306anyk9rsvl4i4h7ihchw-bash-interactive-4.4-p23-dev
copying path '/nix/store/xq77wmzk8d306anyk9rsvl4i4h7ihchw-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.12-xanmod1-cacule, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `""`
 - channels(nix): `""`
 - nixpkgs: `/nix/store/02cm621rs5wbnmvbq79b12f08hs8xrf0-xfw6vsapwykrrcqhjs4zi4kzwhgji4hx-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3Packages.pynacl
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135149
