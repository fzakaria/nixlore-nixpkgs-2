From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elpaBuild: Delay src evaluation so it can be overridden
Date: Wed, 30 Jun 2021 15:03:55 +0000
Message-ID: <128786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128786
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change allows ELPA packages to have their `src` attribute updated
by `overrideAttrs`.  Without this change the `installPhase` references the
original `src` attribute and overriding is not possible.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Test Case

The following expression only works with the changes in this commit:
```nix
{ pkgs ? import ./. { }
}:

let
  overrides = self: super: {
    corfu = super.corfu.overrideAttrs (orig: {
      version = "0.9";
      src = pkgs.fetchurl {
        url = "https://elpa.gnu.org/packages/corfu-0.9.tar";
        sha256 = "0710bq07j6w6zm49ci1bbx580frdbc62b3hbxwzkwm5204nf78bf";
      };
    });
  };

in

((pkgs.emacsPackagesFor pkgs.emacs).overrideScope' overrides).emacsWithPackages
  (p: [
    p.corfu
  ])
```
/cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128786
base-commit: cc84f3906e1386fd4008e78130566c96776ba44e
