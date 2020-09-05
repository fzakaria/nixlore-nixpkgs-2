From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/config: add defaultPackages option
Date: Sat, 05 Sep 2020 00:57:21 +0000
Message-ID: <97171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97171
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

The option makes it possible to remove default packages to have a more minimal system, by setting it to an empty list.

I suggested that in https://github.com/NixOS/nixpkgs/issues/32405#issuecomment-678659550.

This PR also readds perl, rsync (needed for NixOps) and strace (common debugging tool) which where removed in  https://github.com/NixOS/nixpkgs/pull/91213.

We can add more packages in next release.

Manual:

![Screenshot from 2020-09-06 18-30-10](https://user-images.githubusercontent.com/91113/92330436-08ece380-f06f-11ea-8f40-f0a37985ad84.png)

###### Things done

I built a VM and made sure perl, rsync and strace are present. Also tested to set it to empty list.

`nixos-rebuild build-vm -I nixpkgs=~/code/nixpkgs/ -I nixos-config='/home/davidak/root'`

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97171
base-commit: d4f6c94d34dcd146fcb470b4b10c697a3e10cf77
