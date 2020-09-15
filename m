From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.lightparam: fix source and deps
Date: Tue, 15 Sep 2020 18:40:23 +0000
Message-ID: <98065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98065
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
noticed it was broken reviewing #97846

source was broken:
```
hash mismatch in fixed-output derivation '/nix/store/y7x8gnv9b3ydwag4p33n3hz6a3ypin2p-lightparam-0.4.6-py3-none-any.whl':
  wanted: sha256:0cf6962rig1pbghpprg27b78qscycnprpcbdl2vay222a8b319pc
  got:    sha256:0hxchr7gqs09xzblw4l9rr50vcqrr3iclgj4f3gpihf4mhp0nxkr
```
deps were also broken

ZHF: #97479

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
https://github.com/NixOS/nixpkgs/pull/98065
4 packages built:
python37Packages.lightparam python37Packages.stytra python38Packages.lightparam python38Packages.stytra
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98065
base-commit: 2003495474b512e377eafe379ed02d8c39d495cb
