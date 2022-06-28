From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Script to render changed NixOS options quickly
Date: Tue, 28 Jun 2022 16:08:13 +0000
Message-ID: <179457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179457
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Expression that renders changed option docs quickly.

Good for quick review: renders in 9s with substituters enabled, or 3s with substituters disabled.
These are _interactive times_, as opposed to a full build of the manual + agony trying to find your options in an overburdened browser tab.

TODO
 - [ ] force `git diff --name-only` files into a `buildInSandbox = false` list
    - poc; replace cassandra by wiring a list all the way from release.nix. Does assume that all changes intersect with modules-list.nix, so no indirect imports. Maybe compute `genericClosure` on file-typed `imports` exclusively.
       ```diff
       --- a/nixos/modules/misc/documentation.nix
       +++ b/nixos/modules/misc/documentation.nix
       @@ -19,7 +19,8 @@ let
                && builtins.isPath m
                && isFunction f
                && instance ? options
       -        && instance.meta.buildDocsInSandbox or true;
       +        && instance.meta.buildDocsInSandbox or true
       +        && !(m == ../services/databases/cassandra.nix);
       ```
 - [ ] write convenience script around the expression, making common use cases easy (find PR branch-off commit automatically?)
 - [ ] refactor nixos/doc/manual to better support this. Nice to have. Adjacent to making the module system docs tooling properly reusable which is a project in itself
 - [ ] make this tool part of the review instructions
 - [ ] add a github action that renders an image and adds it to the pr description (nice to have)

***I'm way over my nixpkgs time budget so I won't work on this in the foreseeable future. I wrote this because I knew how to do it and if anyone finds it useful, I encourage them to make it mergeable.***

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/179457
base-commit: f38e012f56ff0f9877ecfc42d245a85640c9de8b
