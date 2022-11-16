From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lint-staged: init at 13.0.3
Date: Wed, 16 Nov 2022 20:47:59 +0000
Message-ID: <201549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201549
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- Add the `lint-staged` package @ v13.0.3
- Add myself to the list of maintainers

`lint-staged` provides a graceful workflow for linting partially-staged or fully-staged files in a git repo, usually in a `pre-commit` hook. It can even manage formatting-related side effects to partially-staged files. Oftentimes I see these tasks handled in a very fragile and bespoke way across many projects, but this tool is the only approach I've worked with that hasn't been prone to frustrating bugs while I commit individual hunks of files. At the moment, `lint-staged` is the only reason I prefer keeping a `package.json` around in my non-JS repos. I think it would be great if it were available as a Nix installable since perhaps it could then find greater usage outside of the JS ecosystem.

It appears as though this is the first package to use `buildNpmPackage`! I initially attempted to add `lint-staged` to the list in `node-packages.json`, however I was unable to update the generated file due to an npm package that failed to fetch.

Re: functionality: I've removed `lint-staged` from my personal configs' `package.json` and swapped it out with the package from this branch.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/201549
base-commit: 66d437f59927c1c3eba00a2606efcd8f9bfc13d8
