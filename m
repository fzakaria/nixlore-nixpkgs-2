From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bear` does not work on Ubuntu 20.04
Date: Mon, 08 Aug 2022 17:26:21 +0000
Message-ID: <185137.c1208402061@nixpkgs.nixlore.dev>
In-Reply-To: <185137@nixpkgs.nixlore.dev>
References: <185137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185137#issuecomment-1208402061
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, reinstalling Nix as multi-user (and wiping `/nix` first) didn't resolve the issue, and overwriting my local version from a cached working version also didn't work. Here is what I see from my new multi-user install:

```
pwd: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/cmrzbi094mnl8ki09i05lwzd94r7cmcd-bear-3.0.14/libexec/bear/libexec.so)
pwd: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/j132k1ncfn6gjfd2f5s1gz37170rch4h-gcc-11.3.0-lib/lib/libstdc++.so.6)
pwd: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/j132k1ncfn6gjfd2f5s1gz37170rch4h-gcc-11.3.0-lib/lib/libstdc++.so.6)
pwd: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/j132k1ncfn6gjfd2f5s1gz37170rch4h-gcc-11.3.0-lib/lib/libstdc++.so.6)
pwd: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/j132k1ncfn6gjfd2f5s1gz37170rch4h-gcc-11.3.0-lib/lib/libgcc_s.so.1)
sh: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/cmrzbi094mnl8ki09i05lwzd94r7cmcd-bear-3.0.14/libexec/bear/libexec.so)
sh: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/j132k1ncfn6gjfd2f5s1gz37170rch4h-gcc-11.3.0-lib/lib/libstdc++.so.6)
sh: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/j132k1ncfn6gjfd2f5s1gz37170rch4h-gcc-11.3.0-lib/lib/libstdc++.so.6)
sh: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/j132k1ncfn6gjfd2f5s1gz37170rch4h-gcc-11.3.0-lib/lib/libstdc++.so.6)
sh: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/j132k1ncfn6gjfd2f5s1gz37170rch4h-gcc-11.3.0-lib/lib/libgcc_s.so.1)
mkdir -p out/Debug
mkdir: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/cmrzbi094mnl8ki09i05lwzd94r7cmcd-bear-3.0.14/libexec/bear/libexec.so)
mkdir: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/j132k1ncfn6gjfd2f5s1gz37170rch4h-gcc-11.3.0-lib/lib/libstdc++.so.6)
mkdir: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/j132k1ncfn6gjfd2f5s1gz37170rch4h-gcc-11.3.0-lib/lib/libstdc++.so.6)
mkdir: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/j132k1ncfn6gjfd2f5s1gz37170rch4h-gcc-11.3.0-lib/lib/libstdc++.so.6)
mkdir: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/j132k1ncfn6gjfd2f5s1gz37170rch4h-gcc-11.3.0-lib/lib/libgcc_s.so.1)
```

Output of `ldd` for `bear` looks reasonable:
```
❯ ldd /nix/store/cmrzbi094mnl8ki09i05lwzd94r7cmcd-bear-3.0.14/bin/bear
        linux-vdso.so.1 (0x00007ffd045d1000)
        libspdlog.so.1 => /nix/store/b42ka6040v0clww8xckx6dpiwib7r04a-spdlog-1.10.0/lib/libspdlog.so.1 (0x00007fb3c7da7000)
        libfmt.so.8 => /nix/store/jbwa93lcbl3vazc8klkc4jkqqrjczjfn-fmt-8.0.1/lib/libfmt.so.8 (0x00007fb3c7d82000)
        libstdc++.so.6 => /nix/store/j132k1ncfn6gjfd2f5s1gz37170rch4h-gcc-11.3.0-lib/lib/libstdc++.so.6 (0x00007fb3c7b6f000)
        libgcc_s.so.1 => /nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/libgcc_s.so.1 (0x00007fb3c7b55000)
        libc.so.6 => /nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/libc.so.6 (0x00007fb3c7955000)
        /nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/ld-linux-x86-64.so.2 => /lib64/ld-linux-x86-64.so.2 (0x00007fb3c7e2e000)
        libm.so.6 => /nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/libm.so.6 (0x00007fb3c787c000)
```

I notice though that the errors are occurring when my top-level `make` calls `exec` (`pwd`, `sh` and `mkdir` at the start of the lines in the output). One hint I noticed is that the errors only occur when `bear` intercepts and execs programs that aren't Nix-sourced. For example if I start a shell using Nix's `coreutils` instead of my system ones, the errors on `pwd`, `sh` and `mkdir` go away.

### Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-41-generic, Ubuntu, 20.04.4 LTS (Focal Fossa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
