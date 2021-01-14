From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixpart0: stdenv.lib -> lib
Date: Thu, 14 Jan 2021 15:49:34 +0000
Message-ID: <109376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109376
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

This fixes an evaluation error introduced by #108978:
```
error: --- TypeError ------------------------------------------------------------------------------------------------------------------------- nix
at: (12:12) in file: /nix/store/d6ydr6nsv9hra4ncdgpmg6x16744sb3m-source/pkgs/tools/filesystems/nixpart/0.4/default.nix

    11| let
    12|   blivet = import ./blivet.nix {
      |            ^
    13|     inherit stdenv fetchurl buildPythonApplication;

anonymous function at /nix/store/d6ydr6nsv9hra4ncdgpmg6x16744sb3m-source/pkgs/tools/filesystems/nixpart/0.4/blivet.nix:3:1 called without required argument 'lib'
```
The package currently can't be build for either `python3` because it's disabled or `python2` because `pycurl` doesn't support `python2`anymore.
```
$ nix build -f . python3Packages.nixpart0
error: --- ThrownError -------------------------------------------------------------------------- nix
nixpart-0.4.1 not supported for interpreter python3.8

$ nix build -f . pythonPackages.nixpart0
error: --- ThrownError -------------------------------------------------------------------------- nix
pycurl-7.43.0.6 not supported for interpreter python2.7
```
Despite the fact this package can't be build, I replaced all the remaining `stdenv.lib` references.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109376
base-commit: 5ecaaf1ba8041e331c6bdf5c89985861d2a01619
