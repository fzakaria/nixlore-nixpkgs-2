From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tup: 0.7.9 -> 0.7.10
Date: Sat, 31 Oct 2020 10:33:44 +0000
Message-ID: <102218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102218
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

> Hi all, the latest master has been tagged as v0.7.10. Notable changes
> include:
> 
>  - Fixed several 'tup version' issues with bootstrapped or non-git tup
>  - Fixed several issues with clang on Windows
>  - Fixed an error in setting PGID for subprocesses (thanks Samuel!)
>  - Fixed a few issues with generated files that become normal
> (user-created) files
>  - Fixed an issue with ignored files and Visual Studio (thanks Aaron!)
>  - Improvements to 'tup generate' build scripts (thanks Michael!)
>  - Merged an old pull request for initial NetBSD support (thanks Kamil!),
>     though more work is needed to get this working.
>  - Better support for 32-bit Windows builds (thanks nmlgc!)
>  - Now uses fuse3 by default on Linux, though fuse2 should still work.
>  (Setting CONFIG_TUP_SERVER=fuse in tup.config will use fuse2 when building
> tup)
> 
> Thanks!
> -Mike

Made Tup a multiple output-package. Tup goes to $bin and the setup hook goes to $out.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102218
base-commit: 2da96f3f9c44cf87e07387321f4ca406c1a8bb7e
