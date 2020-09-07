From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixops: add virtualbox base image
Date: Mon, 07 Sep 2020 07:32:22 +0000
Message-ID: <97335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97335
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
NixOps' virtualbox module has the problem to constantly depend on an outdated base image of NixOS.
The following issues are most likely a consequence of this:
https://github.com/NixOS/nixops/issues/1207
https://github.com/NixOS/nixops/issues/835
https://github.com/NixOS/nixops/issues/908

The general problem seems to be that the base images are manually built by maintainers and hardcoded in the nixops vbox module.
Therefore, by design, any stable nixops version found in nixpkgs can never refer to an up-to-date base image of the same nixpkgs version.

###### Things done
Following the suggestion from https://github.com/nix-community/nixops-vbox/issues/9, I'd like to add the image to nixpkgs which will allow nixops users to always get a recent base image from the nixos cache.
Future versions of nixops could just point to this nixpkgs attribute and allow for an improved user experience.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97335
base-commit: b1d61eb5778835a56706aa72866523087c7d9104
