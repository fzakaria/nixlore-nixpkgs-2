From: "bastiion" <bastiion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] web/cypress: fixed binary_state.json to be in opt
Date: Tue, 25 May 2021 18:13:12 +0000
Message-ID: <124406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124406
X-GitHub-Login: bastiion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Cypress does not run with the official nix derivation
```
  ✖  Verifying Cypress can run /nix/store/1b7qag5jsl7slqskh0034rc17m5j2kal-cypress-7.1.0/bin
    → EROFS: read-only file system, open '/nix/store/1b7qag5jsl7slqskh0034rc17m5j2kal-cypress-7.1.0/binary_state.json'
An unexpected error occurred while verifying the Cypress executable.

Please search Cypress documentation for possible solutions:

https://on.cypress.io

Check if there is a GitHub issue describing this crash:

https://github.com/cypress-io/cypress/issues

Consider opening a new issue.

----------

Error: EROFS: read-only file system, open '/nix/store/1b7qag5jsl7slqskh0034rc17m5j2kal-cypress-7.1.0/binary_state.json'

----------

Platform: linux (Raspbian - 20.09.20210228.df8e3bd)
Cypress Version: 7.1.0


```
Just for reference, it was tested on NixOS, not on Raspbian, opposed to the error message output.

This was easy to fix, by placing the `binary_state.json` file into the correct directory.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124406
base-commit: 71f690f87d6957286f931c8a3826ad688573dec4
