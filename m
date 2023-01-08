From: "chriswarbo" <chriswarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchMavenArtifact: add support for arbitrary "type" (file extension)
Date: Sun, 08 Jan 2023 16:12:28 +0000
Message-ID: <209711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209711
X-GitHub-Login: chriswarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchMavenArtifact` was hard-coded to fetch `.jar` files, but most Maven projects also provide `.pom` files (XML metadata), and some provide others like `.war`, etc.

Maven terminology calls these 'types', so this commit adds a `type` argument to `fetchMavenArtifact`; defaulting to `"jar"` to preserve existing behaviour.

Tested by building the `nailgun` package, which uses `fetchMavenArtifact` for its .jar. We can test the ability to fetch a POM by using the same call, but give `type = "pom";` and update the hash:
```
nix-repl> :b ((import ./. {}).fetchMavenArtifact {
    groupId = "com.facebook";
    artifactId = "nailgun-server";
    version = "1.0.0";
    sha256 = "sha256-p6USWrqi1sx8afXJT1b3BoRizjonAzGPt91YN0IADyU=";
    type = "pom";
  }).pom
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209711
base-commit: 4abd1a9ecdd21cc033df0c6529292dfa4b2a2b4f
