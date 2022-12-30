From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] Julia build system
Date: Fri, 30 Dec 2022 17:01:58 +0000
Message-ID: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR adds a build system for Julia packages and artifacts loosely based on the `octave` one. The main entry point is the `withPackages` function added as a `passthru` attribute to Julia compilers. An example usage is
```nix
pkgs.julia-bin.withPackages
  (ps: with ps; [ Plots ])
  (ps: with ps; [
    { pname = "Tokenize";
      version = "0.5.25";
      src = fetchurl {
        url = "https://pkg.julialang.org/package/0796e94c-ce3b-5d07-9a54-7f471281c624/90538bf898832b6ebd900fa40f223e695970e3a5";
        name = "julia-bin-1.8.3-Tokenize-0.5.25.tar.gz";
        sha256 = "00437718f09d81958e86c2131f3f8b63e0975494e505f6c7b62f872a5a102f51";
      };
    }

    { pname = "CSTParser";
      version = "3.3.6";
      src = fetchurl {
        url = "https://pkg.julialang.org/package/00ebfdb7-1f24-5e51-bd34-a7502290713f/3ddd48d200eb8ddf9cb3e0189fc059fd49b97c1f";
        name = "julia-bin-1.8.3-CSTParser-3.3.6.tar.gz";
        sha256 = "647fc5588cb87362d216401a0a4124d41b80a85618a94098a737ad38ae5786c4";
      };
      requiredJuliaPackages = [ Tokenize ];
    }
  ])
```
The first argument includes packages included in `nixpkgs` while the second permits to include upstream packages. A suitable definition for the latter is obtained with `julia2nix`.

### License

I've not found a simple automatic way to determine the license of packages. For this reason the packages included in this PR in the file [pkgs/development/julia-modules/default.nix](https://github.com/NixOS/nixpkgs/compare/master...fedeinthemix:wip-julia-build-system?expand=1#diff-8495e0e2ebb556a07deb739c21673bd5b2b9326c34303524feaf751b98e0f12e) are meant for test purposes. These are all the dependencies for the package `Plots` (counting artifacts separately, almost 200!). This is a notable package currently not working in `nixpkgs` and patched by the proposed build system. All entries were imported with `julia2nix`.

There are some discussions about licenses [here](https://discourse.julialang.org/t/licensing-julia-wrappers/38973)

### Testing

When you test it, please make sure not to have any of the tested packages in your home depot. One way to avoid problems is to point the first entry in the environment variable `DEPOT_PATH` to an empty temporary directors.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

@ninjin @7c6f434c  @NickCao

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208379
base-commit: 30a6a3cded93b42ba2c6efcb3f65140e5d46052b
