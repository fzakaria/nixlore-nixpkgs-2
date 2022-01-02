From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: megacmd install fails
Date: Sun, 02 Jan 2022 16:58:53 +0000
Message-ID: <153230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153230
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When installing `megacmd` on Nixos, the package fails to install:
```
error: builder for '/nix/store/nzlpysscxw8pvlf8y2cw5irz758zzlsp-megacmd-1.4.0.drv' failed with exit code 1;
       last 10 log lines:
       > autoreconf: running: aclocal --force -I m4
       > aclocal: warning: couldn't open directory 'm4': No such file or directory
       > configure.ac:53: error: AM_INIT_AUTOMAKE expanded multiple times
       > /nix/store/gyd21xwc9fw3g68f5dqczfhjk2jh3za7-automake-1.16.5/share/aclocal-1.16/init.m4:29: AM_INIT_AUTOMAKE is expanded from...
       > configure.ac:40: the top level
       > /nix/store/gyd21xwc9fw3g68f5dqczfhjk2jh3za7-automake-1.16.5/share/aclocal-1.16/init.m4:29: AM_INIT_AUTOMAKE is expanded from...
       > configure.ac:53: the top level
       > autom4te: error: /nix/store/vp3ccg1qa4486g8qgkjpvmjpi5p3yv5s-gnum4-1.4.19/bin/m4 failed with exit status: 1
       > aclocal: error: /nix/store/khilbv2w0ixj55clcpsjzpaq0l1bhh2j-autoconf-2.71/bin/autom4te failed with exit status: 1
       > autoreconf: error: aclocal failed with exit status: 1
       For full logs, run 'nix log /nix/store/nzlpysscxw8pvlf8y2cw5irz758zzlsp-megacmd-1.4.0.drv'.
error: 1 dependencies of derivation '/nix/store/283k1pwc530fz24429s4hj8p993kdm14-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g8pgwhrql8nh4769i1gjfg7a7pbfcp5j-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hw8ifng38l44wr1fawr4s41ak4vrmz78-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c0ffxyv1b5zfysw01ay6y2mi14fzz8hf-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/17jjadhvahyki6d20dpmvpzrw8f0g1cv-nixos-system-tuxedo-22.05.20211230.5b091d4.drv' failed to build
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `megacmd` to `configuration.nix`
2. rebuild and switch

### Expected behavior
`megacmd` gets installed and is working find.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Notify maintainers
@lunik1 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.11, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153230
