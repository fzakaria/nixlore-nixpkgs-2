From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/manual/writing-nixos-tests: document how to disable Black silently
Date: Thu, 11 Mar 2021 02:53:49 +0000
Message-ID: <115879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115879
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is following up on a request from @flokli in https://github.com/NixOS/nixpkgs/pull/96515 to add documentation for disabling the Black linter for NixOS tests without generating a warning (re. https://github.com/NixOS/nixpkgs/issues/72964).

I've built the manual with the two commands from the manual to verify the changes:

    make -C nixos/doc/manual
    nix-build nixos/release.nix -A manual.x86_64-linux

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - I don't see any, but I've run the manual's commands for itself, as above.
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
  - Nope, Git has problems with this patch apparently and nixpkgs-review's call to it chokes.  Magit was having issues too, kinda weird.
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
  - That's all this PR does :).
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115879
base-commit: 138d07aa8c7dc70e7c436621de7526ab10f0a580
