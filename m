From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] formula: init at 2.0
Date: Tue, 01 Feb 2022 01:25:05 +0000
Message-ID: <157626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157626
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Builds on x86_64-darwin (emulated on aarch64-darwin via Rosetta 2) but I can't get the executable to install.
```
$ dotnet ./result/lib/formula-dotnet/CommandLine.dll 

[]> h
apply (ap)             - Start an apply task. Use: apply transformstep
confhelp (ch)          - Provides help about module configurations and settings
core (cr)              - Prints reduced rule set for domains / transforms. Use: core module_name
del (d)                - Deletes a variable. Use: del var.
det (dt)               - Prints details about the compiled module with the given name. Use: det modname
downgrade (dg)         - Attempts to downgrade a (partial) model to Formula V1. Use: downgrade module_name
exit (x)               - Exits the interface loop.
extract (ex)           - Extract and install a result. Use: extract (app_id | solv_id n) output_name [render_class render_dll]
generate (gn)          - Generate C# data model. Use: generate modname
help (h)               - Prints this message.
interactive (int)      - use: interactive [on | off], will stop interactive prompting (useful for automated tests)
...
```
```
result
└── lib
    └── formula-dotnet
        ├── Antlr4.Runtime.Standard.dll
        ├── CommandLine.deps.json
        ├── CommandLine.dll
        ├── CommandLine.pdb
        ├── CommandLine.runtimeconfig.json
        ├── Core.dll
        ├── Core.pdb
        ├── Microsoft.Z3.dll
        └── runtimes
            ├── macos
            │   └── native
            │       └── libz3.dylib
            ├── ubuntu-x64
            │   └── native
            │       └── libz3.so
            └── win-x64
                └── native
                    └── libz3.dll

9 directories, 11 files
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157626
base-commit: 9f7d08df91168280bfe51e3ab6c651bb0c43ffd8
