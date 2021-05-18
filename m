From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sqlar: fix darwin build
Date: Tue, 18 May 2021 18:42:57 +0000
Message-ID: <123565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123565
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ZHF: #122042
cc @NixOS/nixos-release-managers

Hydra failure: https://hydra.nixos.org/build/142939374/nixlog/1

I made the fuse component optional and disabled it on darwin. Here is the error I'm getting:
```
build flags: SHELL=/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/bash CC=cc CFLAGS=-Wno-error sqlar sqlarfs
cc  -DSQLITE_THREADSAFE=0 -DSQLITE_OMIT_LOAD_EXTENSION -c sqlite3.c
cc -o sqlar  sqlar.c sqlite3.o -lz
cc -o sqlarfs  sqlarfs.c sqlite3.o -lz -lfuse -lpthread -ldl
In file included from sqlarfs.c:10:
In file included from /nix/store/vp11npm0xq09lwrgl5x4f2np33jrax7m-macfuse-stubs-4.1.0/include/fuse.h:9:
In file included from /nix/store/vp11npm0xq09lwrgl5x4f2np33jrax7m-macfuse-stubs-4.1.0/include/fuse/fuse.h:31:
/nix/store/vp11npm0xq09lwrgl5x4f2np33jrax7m-macfuse-stubs-4.1.0/include/fuse/fuse_common.h:52:2: error: Please add -D_FILE_OFFSET_BITS=64 to your compile flags!
#error Please add -D_FILE_OFFSET_BITS=64 to your compile flags!
 ^
1 error generated.
make: *** [Makefile:18: sqlarfs] Error 1
```
I'm not sure if it's safe to just do what it says there, and don't know much about fuse in general.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123565
base-commit: 21d7a60cefe72ebdd23203ee1afbf4b9dfe68fb2
