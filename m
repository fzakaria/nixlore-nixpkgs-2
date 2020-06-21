From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Unbreak dsniff by partially reverting a commit to libpcap
Date: Sun, 21 Jun 2020 11:23:15 +0000
Message-ID: <91221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91221
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In current master, dsniff is [broken](https://hydra.nixos.org/build/122531595/nixlog/1). This is because in commit 34aff7f6973743a5e6e672c01016c4280d471453 we [changed](https://github.com/NixOS/nixpkgs/commit/34aff7f6973743a5e6e672c01016c4280d471453#diff-f14b5b28cf6a58c55c8a89490aed5b31) our libpcap package to no longer provide the static library `libpcap.a`.

This pull request reverts the addition of `rm -f $out/lib/libpcap.a` in the libpcap build, thereby unbreaking dsniff, but I'm not sure whether this is the right approach. @matthewbauer, perhaps you can comment on this? According to your commit message, you just wanted to strip more things. Perhaps the removal of the static library was in error?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91221
base-commit: ec2d2fe124663e7f545db158734f68edb952820a
