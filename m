From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fix some nixos-rebuild lints
Date: Fri, 26 Nov 2021 02:18:10 +0000
Message-ID: <147449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147449
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Existing issues requesting ShellCheck compliance: #133088, #21166. [Request from @Artturin](https://github.com/NixOS/nixpkgs/pull/147412#issuecomment-979580023).

###### Open questions

There's [one warning-level issue still reported by ShellCheck](https://www.shellcheck.net/wiki/SC2174):

```
In pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh line 93:
            mkdir -p -m 0755 "$(dirname "$profile")"
                     ^-- SC2174: When used with -p, -m only applies to the deepest directory.
```

The simplest "solution" would be to remove the `-p`, but I'm not sure whether I can assume that `/nix/var/nix/profiles/system-profiles` will always exist when running `nixos-rebuild`. The less simple solution would be to `mkdir` each of the ancestor directories in turn, but I'm not sure whether *all* of them should have mode 0755.

I'll take care of `SSHOPTS` in a separate PR, since it's a more risky change.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

@Artturin ^

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147449
base-commit: fbe1987642a36b122f84506bf28268f342085887
