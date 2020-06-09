From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnutls: 3.6.13 -> 3.6.14
Date: Tue, 09 Jun 2020 06:24:59 +0000
Message-ID: <89884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89884
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2020-13777 [1].

Changes: https://lists.gnupg.org/pipermail/gnutls-help/2020-June/004648.html

[1] https://nvd.nist.gov/vuln/detail/CVE-2020-13777

###### Motivation for this change

Saw this thread on Twitter: https://twitter.com/__agwa/status/1270054737317113857. Noticed it hadn't been updated in Nixpkgs yet, so here I am.

See https://gitlab.com/gnutls/gnutls/-/issues/1011 and the aforementioned Twitter thread for more info.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @vcunat (you merged/reviewed/dealt with the previous bump)

I built and tested against master; currently building against staging. Might take a while.

EDIT: Took a lot less time than I expected. Built fine and binaries still work fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89884
base-commit: 8576d24b2ac27a216b6e32b167c258ae4f8bfe69
