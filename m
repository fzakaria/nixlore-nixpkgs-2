From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Don't `createHome` for the `hydra` user
Date: Sun, 24 Jan 2021 21:44:14 +0000
Message-ID: <110722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110722
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… since `hydra-init` already takes care of creating `/var/lib/hydra`,
which is `hydra`'s home directory

###### Motivation for this change

Fixes https://github.com/NixOS/nixpkgs/issues/109481

###### Things done

I tested that this works for the `hydra` service run by dhall-lang.org: https://github.com/dhall-lang/dhall-lang/pull/1133

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110722
base-commit: de121de16ef947bc8e8bfdaa37b5c6cc506050c6
