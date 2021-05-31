From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] samba: add python dependencies to buildInputs
Date: Mon, 31 May 2021 16:46:54 +0000
Message-ID: <125105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125105
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
```
package = pkgs.samba4.override {
  enableLDAP = true;
  enablePrinting = true;
  enableMDNS = true;
  enableDomainController = true;
  enableRegedit = true;
};
```
I couldn't build Samba after the most recent bump (#124693), this fixed things. It seems both are only needed for AD, I haven't tested building it in other configurations than above.

I should probably trim my configuration - I don't think I actually need ldap support at all here :sweat_smile: - but I thought this would be worth PRing regardless. There might be more breakage elsewhere, and I imagine this needs backporting same as the other PR.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/125105
base-commit: 564f9b1da49b5d83aee8aa655d9036aa96b954a4
