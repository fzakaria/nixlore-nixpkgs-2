From: "vrinek" <vrinek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kaput-cli: init at 1.1.1
Date: Sun, 21 Mar 2021 10:15:56 +0000
Message-ID: <117110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117110
X-GitHub-Login: vrinek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`kaput-cli` is a CLI for put.io. It helps me script some of my workflow and I think others might find it useful as well.

This is my first time adding a package, so please point out anything I have missed.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
❯ nix path-info --json --all | jq -r 'sort_by(.registrationTime)[-11:-1][].path' | grep kaput | xargs nix path-info -Shs
/nix/store/fqia559rfp7ziplndpyzfjq1vzzimggh-kaput-cli-modules-1.1.1       43.1M  254.1M
/nix/store/p80bq37vg2dc2vwr9i86f48fxyna4n87-kaput-cli                     43.3M  297.4M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117110
base-commit: 50251219bf55ad3fd956ef5844b2efbdaad1b90c
