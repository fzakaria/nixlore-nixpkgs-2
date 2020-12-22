From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/restic: add repositoryFile option
Date: Tue, 22 Dec 2020 13:46:09 +0000
Message-ID: <107404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107404
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces the new `repositoryFile` option that sets the `RESTIC_REPOSITORY_FILE` environment variable. It is mutually exclusive with the `repository` option, but one of them has to be set.

###### Motivation for this change

When backing up to a [restic Rest Server](https://github.com/restic/rest-server), the credentials have to be passed in the repository URL. With the currently available `repository` option, they would be stored world-readable in the nix store.

In version 0.11.0 restic [added](https://github.com/restic/restic/pull/2910) support for passing the repository in a file instead of specifying it on the command line. This makes it possible to store the credentials outside of the nix store.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107404
base-commit: aed8afc300d82099890aafeeb631e5fc78d3469c
