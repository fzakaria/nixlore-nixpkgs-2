From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] ydotool: 0.1.8 -> 2021-01-20
Date: Fri, 02 Apr 2021 21:16:57 +0000
Message-ID: <118364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118364
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Upgrading ydotool gives two big features:
1. support for sleep, making it easier to combine with sway
2. recording support. Allowing you to record macros!

This does however make the daemon a bit unstable, I had it crash
on my when trying to type.
However the daemon is optional, and there are several upstream issues about this [1] [2].
So I think it's a good change.

[1]: https://github.com/ReimuNotMoe/ydotool/issues/106
[2]: https://github.com/ReimuNotMoe/ydotool/issues/103

Furthermore several libraries had to be upgraded with this change as well,
or else ydotool got compile errors.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
  I used ripgrep, I can't get this to work.
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  ydotoolsd is more unstable, but that's an upstream problem I believe.
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Another thing to note is that I made several pull requests that fix nix builds:
+ https://github.com/YukiWorkshop/libuInputPlus/pull/7
+ https://github.com/YukiWorkshop/libevdevPlus/pull/10
+ https://github.com/YukiWorkshop/IODash/pull/2
+ https://github.com/ReimuNotMoe/ydotool/pull/105

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118364
base-commit: 032fc65fcaa407f099d6ab1e1276e24852f07dde
