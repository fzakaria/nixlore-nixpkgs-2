From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] python3Packages.spacy_models: 2.3.0 -> 3.0.0
Date: Sun, 16 May 2021 08:21:32 +0000
Message-ID: <123208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123208
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update all spaCy models to models that are compatible with spaCy
3.0.x.

- In order to support the tranformer-based models, the
  spacy-transformers package had to be added (plus some missing
  transitive dependencies).
- For the Chinese models, the spaCy fork of pkuseg (spacy-pkuseg) is
  now required. This PR adds spacy-pkuseg, since it was not yet in
  nixpkgs.
- For the Russian models, the pymorphy2 package is required. This
  PR adds pymorph2 and some missing transitive dependencies.

ZHF: #122042 (all models have been broken since the update to spaCy 3)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/123208
base-commit: 0f26006423d52b42994bde1c9db8ea51ff643bf7
