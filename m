From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mastodon: fix media refresh
Date: Wed, 24 Feb 2021 18:25:01 +0000
Message-ID: <114266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114266
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixing write error on startup `tootctl media refresh --domain DOMAIN --verbose --force`
```
Processing 1057873106........
Processing 1057873107........
Error processing 1057873107........: File exists @ dir_s_mkdir - /nix/store/72d328fc4jc2rsrngaf2lnlcb6xa3qfp-mastodon-3.3.0/public/system
Error processing 1057873106........: File exists @ dir_s_mkdir - /nix/store/72d328fc4jc2rsrngaf2lnlcb6xa3qfp-mastodon-3.3.0/public/system
```
cc @erictapen
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114266
base-commit: ca16e7dc52d0bf56d19147acba273f39318d1235
