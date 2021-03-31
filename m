From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libtheora: Fix compilation when MACOSX_DEPLOYMENT_TARGET=11
Date: Wed, 31 Mar 2021 10:48:25 +0000
Message-ID: <118132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118132
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MACOSX_DEPLOYMENT_TARGET will be 11.0 when built in arm64. libtheora's
libtool version doesn't handle this well, resulting in the linking phase
missing the "-Wl,-undefined -Wl,dynamic_lookup" args :
```
libtheora> Undefined symbols for architecture arm64:
libtheora> "_th_comment_add", referenced from:
libtheora> _theora_comment_add in apiwrapper.o
libtheora> "_th_comment_add_tag", referenced from:
libtheora> _theora_comment_add_tag in apiwrapper.o
libtheora> "_th_comment_clear", referenced from:
libtheora> _theora_comment_clear in apiwrapper.o
libtheora> "_th_comment_init", referenced from:
libtheora> _theora_comment_init in apiwrapper.o
libtheora> "_th_comment_query", referenced from:
libtheora> _theora_comment_query in apiwrapper.o
libtheora> "_th_comment_query_count", referenced from:
libtheora> _theora_comment_query_count in apiwrapper.o
libtheora> ld: symbol(s) not found for architecture arm64
libtheora> clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
###### Motivation for this change

I've been building packages on an M1 mac using @thefloweringash's apple-silicon branch (https://github.com/NixOS/nixpkgs/pull/105026). With this change I can get libtheora & ffmpeg building on arm.

~By itself this fix doesn't really help anything, but rather than add to the amount of stuff to be reviewed in https://github.com/NixOS/nixpkgs/pull/105026 I thought it might be better to submit this separately?~

~Would it be preferable to only set preConfigure on darwin, or run it everywhere for consistency?~

Tested using, eg, `nix build -f . libtheora` on master, and `nix build -f . --argstr system aarch64-darwin libtheora` on https://github.com/thefloweringash/nixpkgs/tree/apple-silicon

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118132
base-commit: 85e9b4acf4827a4bca98af080ff51ca160586e14
