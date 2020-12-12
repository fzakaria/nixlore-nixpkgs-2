From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gauche:_0.9.9_=E2=86=92_0.9.10?=
Date: Sat, 12 Dec 2020 04:08:29 +0000
Message-ID: <106679.c743698051@nixpkgs.nixlore.dev>
In-Reply-To: <106679@nixpkgs.nixlore.dev>
References: <106679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106679#issuecomment-743698051
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails on darwin with

```
GAUCHE_LOAD_PATH="" GAUCHE_DYNLOAD_PATH="" "gosh"  -l./preload -I../src -I../lib -I../lib `cat ./features.flags` geninsn ./vminsn.scm
/nix/store/drz9yxh2v1swn9yl88c8w5g0x69b8wk2-bash-4.4-p23/bin/bash: gosh: command not found
grep '^#define GC_[0-9A-Z_]*THREADS' ../gc/include/config.h >> gauche/config_threads.h || :
make[1]: *** [Makefile:282: gauche/vminsn.h] Error 127
make[1]: *** Waiting for unfinished jobs....
/nix/store/drz9yxh2v1swn9yl88c8w5g0x69b8wk2-bash-4.4-p23/bin/bash: gosh: command not found
make[1]: *** [Makefile:279: gauche/priv/builtin-syms.h] Error 127
/nix/store/drz9yxh2v1swn9yl88c8w5g0x69b8wk2-bash-4.4-p23/bin/bash: gosh: command not found
make[1]: *** [Makefile:282: vminsn.c] Error 127
make[1]: Leaving directory '/private/tmp/nix-build-gauche-0.9.9.drv-0/source/src'
make: *** [Makefile:45: all] Error 1
builder for '/nix/store/556vk76mwbic7rkhjciv3kjkckh750b6-gauche-0.9.9.drv' failed with exit code 2
error: build of '/nix/store/556vk76mwbic7rkhjciv3kjkckh750b6-gauche-0.9.9.drv' failed
```

@mnacamura setting autoreconfPhase doesn't seem to resolve it.
