From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: yadm
Date: Sun, 24 Sep 2023 11:43:40 +0000
Message-ID: <257078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257078
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. An attempt to update to today's nixpkgs-unstable on an `x86_64-linux ` NixOS machine failed with the following error message:

### Build log

```console
building '/nix/store/89mn6j30zh62x78y4xpwiajivadbdz67-signal-desktop-6.31.0_fish-completions.drv'...
error: builder for '/nix/store/mzca1wr9jrll1gwxgjblfs8n71qrmw8m-python2.7-oildev-unstable-2021-07-14.drv' failed with exit code 1;
       last 10 log lines:
       >   215 | # define _XOPEN_SOURCE  700
       >       |
       > OK _test/unit/pyext/libc_test.py.log
       >   (pyext/setup_posix.py) -> posix_.so
       > pyext/posixmodule.c: In function ‘posix_close_’:
       > pyext/posixmodule.c:1985:10: warning: implicit declaration of function ‘_PyVerify_fd’ [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >  1985 |     if (!_PyVerify_fd(fd))
       >       |          ^~~~~~~~~~~~
       > FATAL: FAIL _test/unit/pyext/posix_test.py.log
       > /nix/store/vr6wwdxkmyy44sg0gwxi10b8fc5zhwz0-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/mzca1wr9jrll1gwxgjblfs8n71qrmw8m-python2.7-oildev-unstable-2021-07-14.drv'.
error: 1 dependencies of derivation '/nix/store/ari8af043m8lkrn8i597dbadj3qnlvq3-resholve-0.9.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ilpxzj9y7iankd3f6cf9idlha12idqrj-yadm-3.2.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xfrh0h7kanwrscrazdkxm0hmj6z08xy6-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z8nwlwq8pcw660ncdjfff9095p9kijcw-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/837iznjah8wihr188vpl7h9ybbg2pnky-yadm-3.2.2_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q119bih7q1j0fcyz547nj41gzs2a5kgl-nixos-system-nixbox-23.11.20230922.e35dcc0.drv' failed to build
```

Output of  `nix log /nix/store/mzca1wr9jrll1gwxgjblfs8n71qrmw8m-python2.7-oildev-unstable-2021-07-14.drv`:

https://gist.github.com/nadir-yttrium/cf625ac912c3de16b64d9e27552d917d

### Additional context

I could reproduce this on several x86_64-linux NixOS machines. I'm a newbie but it looks to be like recent changes with either resholve or oildev are the issue. 

### Notify maintainers

@abathur 


### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.4, NixOS, 23.11 (Tapir), 23.11.20230919.5ba549e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - channels(nixie): `""`
 - nixpkgs: `/nix/store/cz973qsjldbw4x7fx0rwcvhr9k645vz2-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257078
