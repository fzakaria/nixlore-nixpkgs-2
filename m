From: "steshaw" <steshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rescuetime: 2.16.2.1 -> 2.16.3.1
Date: Fri, 21 Aug 2020 01:18:02 +0000
Message-ID: <95883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95883
X-GitHub-Login: steshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I am trying to upgrade NixOS 20.03 but I can't because `rescuetime` is broken. See https://github.com/NixOS/nixpkgs/issues/87226. i.e. the following fails with a sha256 error:
```sh-session
$ sudo nixos-rebuild switch --upgrade
```
I previously raised the PR https://github.com/NixOS/nixpkgs/pull/95860 to patch `nixos-20.03` but I think the process is to patch `master` first and then cherry-pick to backport.

The shas were broken for 2.14.5.2 on `nixos-20.03` because the urls where pointing directly at the current version of rescuetime. The same is the case on `master` which has shas for the 2.16.2.1 `.deb` files. e.g.

https://www.rescuetime.com/installers/rescuetime_current_amd64.deb

So, I've upgraded to the latest version, fixed the urls, and changed the sha256s.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] ~macOS~
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`).
  NOTE: only able to test amd64 platform.
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] ~Ensured that relevant documentation is up to date~
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95883
base-commit: 241b65c5967ee217301d98ff19f77ea901acb5e1
