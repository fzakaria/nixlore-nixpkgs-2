From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Limit exclusion of info/dir in builder.pl, fixes #242394
Date: Sun, 09 Jul 2023 20:25:28 +0000
Message-ID: <242532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242532
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Description of changes

While trying to exclude a generated `/share/info/dir` in a package from symlinking into a profile, we also ended up excluding the Emacs info manual for `dired-x`.  This change excludes only the dir file.

This entails rebuild-the-world, but I've verified with the following small flake that it can rebuild up to emacs and exhibits the desired fix. Just set `inputs.nixpkgs.url` to this commit vs base commit.
```nix
{
  outputs = { nixpkgs, ... }: {
    packages.x86_64-linux.builder-bug =
      let pkgs = nixpkgs.legacyPackages.x86_64-linux; in
      pkgs.buildEnv {
        name = "build-emacs";
        # Need emacs and one other package that puts something in /share/info.
        paths = [ pkgs.emacs29 pkgs.time ];
      };
  };
}
```
```
% ls result-before/share/info/dir*
zsh: no matches found: result-before/share/info/dir*

% ls result-after/share/info/dir*
result-after/share/info/dired-x.info.gz@
```
###### Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/242532
base-commit: 6610f459f33fd7eba9cf8d43bbd793802716aa11
