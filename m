From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] multipath-tools: Fix build failure due to GZIP make var
Date: Tue, 02 Jun 2020 15:41:14 +0000
Message-ID: <89367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89367
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`multipath-tools` fails to build. This is a fix for the problem mentioned in #86348.

The `multipath-tools` makefiles use `GZIP` as a variable name but this is
also the name of the environment variable `gzip` uses to get its default
options.

Normally, this wouldn't get into the environment but nixpkgs exports
`GZIP=-n` in a setup hook. This in turn causes `make` to export its own
value for this variable. `gzip` objects to having `-c` in the environment
variable and aborts, causing the build to fail.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/89367)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89367
base-commit: a823f46be01fe3c88ebb98c1f444d1f85975f4ee
