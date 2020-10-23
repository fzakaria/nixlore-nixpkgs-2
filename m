From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ptcollab: init at 0.3.4.1
Date: Fri, 23 Oct 2020 07:55:11 +0000
Message-ID: <101446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101446
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[FOSS music tracker packaging](https://github.com/NixOS/nixpkgs/issues/81815), cc @fgaz 

Adding [ptcollab](https://yuxshao.github.io/ptcollab/): a music editor for the pxtone format with the capability of collaborative editing over the network. Basically [Drawpile](https://drawpile.net/about/) but for music.

~~Packaged here is the latest commit instead of the latest release due to https://github.com/yuxshao/ptcollab/issues/3 adding various install-time improvements.~~ Bumped to version 0.3.4.1.

Tested on NixOS & Ubuntu, including the networking part. Darwin is supported upstream, but needs Qt5.15 afaict which we're currently lacking on that platform. I hence marked it broken on Darwin - or would marking it broken for something like `lib.strings.versionOlder qtbase.version "5.15.0"` be the better approach here?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101446
base-commit: cc496fd42dcd5a902f920045a537cba700b94a9a
