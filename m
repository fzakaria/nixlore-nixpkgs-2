From: "reedrw" <reedrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nq: fix tq
Date: Thu, 27 May 2021 13:28:32 +0000
Message-ID: <124585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124585
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
occurrences of `fq` in `tq`'s code was previously replaced with `/nix/store/xkcifwgsf2glhwha2zbjca295b07v8br-/nix/store/xkcifwgsf2glhwha2zbjca295b07v8br-nq-0.4/bin/nq-0.4/bin/fq` due to `fq` first being replaced by the store path for `fq` and then the `nq` in the store path being replaced by the store path again. This PR fixes the issue by changing the substitution order.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/124585
base-commit: ea595a2013b782acbf690dc571ead4f2fd17cfb8
