From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cq-editor: fix build
Date: Thu, 25 Jun 2020 12:31:35 +0000
Message-ID: <91489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91489
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Will close #91483 and do the `spyder_3` half of #91484 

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

Unfortunately I can't get cq-editor working with Python 3.8, so I've set it to 3.7.

@jonringer, I see you added toml to pylint's nativeBuildInputs in https://github.com/NixOS/nixpkgs/commit/27f0dabfbfbc15a4233827f08fa36e725f27ca54. I think it needs to be propagated due to the errors in #91484 and https://github.com/PyCQA/pylint/blob/a73585740398052ccd6c67d33869d9049a27e8c7/pylint/__pkginfo__.py#L43 so I've done that in this PR. Is that OK?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91489
base-commit: c4ca9ba10d66ca5479d816f60c251b5593536d97
