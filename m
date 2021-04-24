From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: add instructions for creating package tests
Date: Sat, 24 Apr 2021 15:03:44 +0000
Message-ID: <120534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120534
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a **big milestone** in the effort to add tests to packages that was started by @Profpatsch in 2017 (see [NixCon talk](https://www.youtube.com/watch?v=5Z7IckV6gao&list=PLgknCdxP89ReQzhfKwMYjLdwWsc7us8ns&index=15) ). With documentation, people can actually create tests that can be used to ensure quality and help reviews and automatic updates!

Closes #73076
Closes #27604
Closes #46632

This is not perfect, but better than not having it documented.

I would like to link to better examples, but we don't have them yet. That changes hopefully with this documentation.

This introduces the term "Nix package tests" in addition to "NixOS module tests", or "package tests", "nixos tests", "module tests" for short.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120534
base-commit: b7e08de1e9e9a3e484fd8952151c59571e5c479c
