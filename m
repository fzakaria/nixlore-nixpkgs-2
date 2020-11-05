From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] WIP: wrapAppsHook: unify wrapper generation Gapps/Python/Qt/...
Date: Thu, 05 Nov 2020 17:48:24 +0000
Message-ID: <102949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102949
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

We have several hooks that generate wrappers. When multiple of these are used in a build, this results in nested wrappers. Typically, we disable the wrapper generation of all but one of the hooks then, but this is a manual step.

With this change, a new hook is created that is propagated by the other hooks (GApps/Python/Qt). These hooks export to an environment variable of their own, but also to a common variable which the new hook will then use.

This is a prerequisite to go to declarative wrappers as well.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

## TODO

This is not functioning yet.

- [ ] Agree about the name of the hook and the environment variable that is used
- [ ] Qt used to not wrap scripts. This hook no longer distinguishes between scripts and binaries. OK?
- [ ] Python. Not implemented yet. Needs https://github.com/NixOS/nixpkgs/pull/102613
- [ ] Tests
- [ ] GApps. Needs testing. GApps hook has tests.
- [ ] Update docs
- [ ] release notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102949
base-commit: 820f3be9b49101f554054051bb84c678f445a46b
