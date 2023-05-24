From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zsh for armv7l (cross-compiled)
Date: Wed, 24 May 2023 11:20:46 +0000
Message-ID: <233805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233805
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build nixpkgs/4492ca73e56d312e6db480454b9d75f222385edb#pkgsCross.armv7l-hf-multiplatform.zsh

### Build log
```
armv7l-unknown-linux-gnueabihf-gcc -c -I. -I../Src -I../Src -I../Src/Zle -I. -I/nix/store/05hlnl1m1fk771spr9h6yp6dmlf9h1fp-pcre-8.45-dev/include -DHAVE_CONFIG_H -Wall -Wmissing-prototypes -O2  -o builtin.o builtin.c
In file included from zsh.mdh:17,
                 from builtin.c:33:
zsh_system.h:473:3: error: #error "Don't know how to change UID"
  473 | # error "Don't know how to change UID"
      |   ^~~~~
zsh_system.h:477:3: error: #error "Don't know how to change GID"
  477 | # error "Don't know how to change GID"
      |   ^~~~~
In file included from zsh.mdh:21:
prototypes.h:118:12: error: conflicting types for 'gettimeofday'; have 'int(struct timeval *, struct timezone *)'
  118 | extern int gettimeofday _((struct timeval *tv, struct timezone *tz));
      |            ^~~~~~~~~~~~
In file included from zsh_system.h:238:
/nix/store/625nlpkm67nfw8i8s9ncp0dszlh4nvag-glibc-armv7l-unknown-linux-gnueabihf-2.37-8-dev/include/sys/time.h:67:12: note: previous declaration of 'gettimeofday' with type 'int(struct timeval * restrict,  void * restrict)'
   67 | extern int gettimeofday (struct timeval *__restrict __tv,
      |            ^~~~~~~~~~~~
In file included from zsh.mdh:35:
compat.epro:12:12: error: conflicting types for 'gettimeofday'; have 'int(struct timeval *, struct timezone *)'
   12 | extern int gettimeofday _((struct timeval*tv,struct timezone*tz));
      |            ^~~~~~~~~~~~
/nix/store/625nlpkm67nfw8i8s9ncp0dszlh4nvag-glibc-armv7l-unknown-linux-gnueabihf-2.37-8-dev/include/sys/time.h:67:12: note: previous declaration of 'gettimeofday' with type 'int(struct timeval * restrict,  void * restrict)'
   67 | extern int gettimeofday (struct timeval *__restrict __tv,
      |            ^~~~~~~~~~~~
compat.epro:33:34: error: expected ')' before ';' token
   33 | extern unsigned long strtoul(nptr;
      |                                  ^
      |                                  )

```
([full log](https://gist.github.com/2xsaiko/ea3c6f275902d688619840f80e1f5068))

### Additional context

Not sure what's going on here, looking at [Gentoo's ebuild](https://gitweb.gentoo.org/repo/gentoo.git/tree/app-shells/zsh/zsh-5.9-r3.ebuild) zsh looks like it should build for ARM without any special handling.

### Notify maintainers

@pSub @Artturin

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.25, NixOS, 23.05 (Stoat), 23.05.20230423.530d157`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233805
