From: "joscha" <joscha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] makeWrapper: add `--add-post-flags arg`
Date: Fri, 23 Jul 2021 04:47:39 +0000
Message-ID: <131170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131170
X-GitHub-Login: joscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dprint`, a code formatting tool allows specifying plugins via command line argument (`--plugins /path/to/1 /path/to/2 ...`).

I am currently doing:
```
  postBuild = ''
    wrapProgram $out/bin/dprint \
      --add-flags '--plugins ${toString selectedPluginSources}'
  '';
```
however that results in the `--plugins ...` flag to be added BEFORE `$@`.
Unfortunately `dprint` expects the options to be only given AFTER any subcommand:
```
USAGE:
    dprint <SUBCOMMAND> [OPTIONS] [--] [file patterns]...
```
which means that if I prefix, `dprint` only ever shows the help page.

E.g. the wrapper that is currently produced as:
```sh
#! /bin/bash
exec -a "$0" "/path/to/original/.dprint-wrapped"  --plugins /dynamic/path/to/any/plugin.wasm "$@"
```
would need to change to:
```sh
#! /bin/bash
exec -a "$0" "/path/to/original/.dprint-wrapped" "$@"  --plugins /dynamic/path/to/any/plugin.wasm
```
I opened https://github.com/dprint/dprint/issues/372#issuecomment-885392335 to see what the maintainer says.

###### Motivation for this change

A binary that supports plugins has subcommands but expects some flags to only ever be passed after a given subcommand.

I haven't done below things as I am not sure this contribution would be accepted at all.

There are also some workarounds I can think of:
* exposing each `dprint` subcommand as a separate nix binary which I then can append the flags to
* writing a custom wrapper not using `wrapProgram`, however I am unsure how I would get the right nix shebang, etc.
* `shift`ing the first parameter of `$@` and embed it in between as a flag

E.g. this nasty workaround:
```
  postBuild = ''
    wrapProgram $out/bin/dprint \
      --run 'subcommand="$1"; shift' \
      --add-flags '"$subcommand" --plugins ${toString selectedPluginSources}'
  '';
```
or this one:
```
  postBuild = ''
    wrapProgram $out/bin/dprint \
      --run 'if [[ "$#" -gt 0 && "$1" != -* ]]; then set -- "$@" --plugins ${toString selectedPluginSources}; fi'
  '';
```
work but are not very robust.

----

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131170
base-commit: 47adaf1d8db880dbd04774641cbdc836c6a1624b
