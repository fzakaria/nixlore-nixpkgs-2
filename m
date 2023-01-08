From: "mpasternacki" <mpasternacki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix gitlab-runner NixOS module
Date: Sun, 08 Jan 2023 16:34:08 +0000
Message-ID: <209716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209716
X-GitHub-Login: mpasternacki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

#197286 broke gitlab-runner module and it doesn't seem it's been tested at all.

The `description` option defaults to null, so without explicit description the module doesn't even evaluate:
```
error: cannot coerce null to a string

       at /nix/store/d02gi2ddx87l037ghfpxg8z7nxkd6f7n-source/nixos/modules/services/continuous-integration/gitlab-runner.nix:15:19:

           14|     in if service ? description
           15|     then "${hash} ${service.description}"
             |                   ^
           16|     else "${name}_${config.networking.hostName}_${hash}";
```
After fixing the condition it still fails to evaluate:
```
error: undefined variable 'name'

       at /nix/store/imscfhwicav9qk3rr0lyg9r8mcxqkn04-source/wip/gitlab-runner.nix:16:13:

           15|     then "${hash} ${service.description}"
           16|     else "${name}_${config.networking.hostName}_${hash}";
             |             ^
           17|
```
With the second issue fixed (or after adding a description as workaround attempt), it fails to build:
```
In /nix/store/m6816c9dasxfi4287rz70aagi9069g7z-gitlab-runner-configure/bin/gitlab-runner-configure line 10:
mkdir -p "$(dirname ""$HOME"/.gitlab-runner/config.toml")"
                      ^---^ SC2027 (warning): The surrounding quotes actually unquote this. Remove or escape them.
                      ^---^ SC2086 (info): Double quote to prevent globbing and word splitting.

Did you mean:
mkdir -p "$(dirname """$HOME""/.gitlab-runner/config.toml")"

For more information:
  https://www.shellcheck.net/wiki/SC2027 -- The surrounding quotes actually u...
  https://www.shellcheck.net/wiki/SC2086 -- Double quote to prevent globbing ...
```
This PR fixes all three issues and makes the module build, which I have actually tested. Second commit fixes style issues flagged by `statix`.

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209716
base-commit: 65b9918ea395e51f33bb15e67663b5f4307b139b
