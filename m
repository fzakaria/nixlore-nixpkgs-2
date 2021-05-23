From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] sublime4: Reintroduce libredirect to fix pkexec invocations
Date: Sun, 23 May 2021 14:38:38 +0000
Message-ID: <124160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124160
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### TODO

* [ ] Based on top of #124157, merge that first.

###### Motivation for this change

https://github.com/NixOS/nixpkgs/pull/124057#pullrequestreview-666212102

@jtojnar Could you try whether you still have problems introduced by the `libredirect` as mentioned on https://github.com/NixOS/nixpkgs/pull/124057#discussion_r637457922 ?

> * it is inherited by children and symbol clashing occurs – this happens a lot for me with ST (crashing child `git`)

I cound not find crashing `git` children, or at least git support in the sidebar seems to work fine.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124160
base-commit: 914bb964733b32976762d4975fde48ec60075998
