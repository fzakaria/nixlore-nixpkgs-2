From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: howard-hinnant-date: pkg-config file has empty libdir, includedir, and version
Date: Wed, 05 Apr 2023 09:31:53 +0000
Message-ID: <224799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224799
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The pkg-config file in `howard-hinnant-date` pkg looks like this:
```
prefix=/nix/store/5fzqhs17r36170gqwp14k5q4cwfazlfm-howard-hinnant-date-3.0.1
exec_prefix=/nix/store/5fzqhs17r36170gqwp14k5q4cwfazlfm-howard-hinnant-date-3.0.1/bin
libdir=
includedir=

Name: date
Description: A date and time library based on the C++11/14/17 <chrono> header
Version:
Libs: -L${libdir} -ldate-tz
Cflags: -I${includedir} -DUSE_OS_TZDB=1 -DONLY_C_LOCALE=0
```
The `libdir` and `includedir` variables are empty. The `Version:` keyword is also empty.  As a result, the flags returned by pkg-config are wrong and checking the version does not work.

### Steps To Reproduce
```console
$ nix-shell -p pkg-config
[nix-shell:~]$ pkg-config --cflags --libs `nix-build --no-out-link '<nixpkgs>' -A howard-hinnant-date.dev`/lib/pkgconfig/date.pc
-DUSE_OS_TZDB=1 -DONLY_C_LOCALE=0 -I -L -ldate-tz

[nix-shell:~]$ pkg-config --cflags --libs `nix-build --no-out-link '<nixpkgs>' -A howard-hinnant-date.dev`/lib/pkgconfig/date.pc ">= 3.0.0"
Requested '/nix/store/0zjnnk3apmnkyznjjvcxqsgaa98yr27m-howard-hinnant-date-3.0.1-dev/lib/pkgconfig/date.pc >= 3.0.0' but version of date is
```
Note the empty `-I` and `-L` and that the package version is actually 3.0.1, i.e. >= 3.0.0.

### Expected behavior

`libdir` and `includedir` should point to the correct directories in the `out` and `dev` outputs of the pkg.

### Notify maintainers

@r-burns

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.20, NixOS, 22.11 (Raccoon), 22.11.git.0503d8f4b2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224799
