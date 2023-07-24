From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.DataUUID: Add patch for CVE-2013-4184
Date: Mon, 24 Jul 2023 15:30:44 +0000
Message-ID: <245193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245193
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds a patch from https://github.com/bleargh45/Data-UUID/pull/40 for CVE-2013-4184 to `perlPackages.DataUUID`. It removes the vulnerable state file functionality completely.

In the case of NixOS the state directory ended up being `/build/`, so saving state didn't work in our case anyway - but could maybe introduce some impurity afaik.
```
$ strace perl -MData::UUID -E 'say Data::UUID->new->create_b64()'
[..]
openat(AT_FDCWD, "/build/.UUID_NODEID", O_WRONLY|O_CREAT|O_TRUNC, 0666) = -1 ENOENT (No such file or directory)
[..]
openat(AT_FDCWD, "/build/.UUID_STATE", O_WRONLY|O_CREAT|O_TRUNC, 0666) = -1 ENOENT (No such file or directory)
```
Gentoo and Debian has marked it as unimportant since it should be mitigated by `fs.protected_symlinks=1`:

- https://bugs.gentoo.org/show_bug.cgi?id=CVE-2013-4184
- https://security-tracker.debian.org/tracker/CVE-2013-4184

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  45 packages built:

- gscan2pdf
- gscan2pdf.man
- hydra_unstable
- perl534Packages.CHI
- perl534Packages.CHI.devdoc
- perl534Packages.CatalystAuthenticationCredentialHTTP
- perl534Packages.CatalystAuthenticationCredentialHTTP.devdoc
- perl534Packages.DataGUID
- perl534Packages.DataGUID.devdoc
- perl534Packages.DataUUID
- perl534Packages.DataUUID.devdoc
- perl534Packages.GrowlGNTP
- perl534Packages.GrowlGNTP.devdoc
- perl534Packages.MojoSAML
- perl534Packages.MojoSAML.devdoc
- perl534Packages.MojoUserAgentCached
- perl534Packages.MojoUserAgentCached.devdoc
- perl534Packages.Test2Harness
- perl534Packages.Test2Harness.devdoc
- perl534Packages.Test2PluginUUID
- perl534Packages.Test2PluginUUID.devdoc
- perl534Packages.Workflow
- perl534Packages.Workflow.devdoc
- perl536Packages.CHI
- perl536Packages.CHI.devdoc
- perl536Packages.CatalystAuthenticationCredentialHTTP
- perl536Packages.CatalystAuthenticationCredentialHTTP.devdoc
- perl536Packages.DataGUID
- perl536Packages.DataGUID.devdoc
- perl536Packages.DataUUID
- perl536Packages.DataUUID.devdoc
- perl536Packages.GrowlGNTP
- perl536Packages.GrowlGNTP.devdoc
- perl536Packages.MojoSAML
- perl536Packages.MojoSAML.devdoc
- perl536Packages.MojoUserAgentCached
- perl536Packages.MojoUserAgentCached.devdoc
- perl536Packages.Test2Harness
- perl536Packages.Test2Harness.devdoc
- perl536Packages.Test2PluginUUID
- perl536Packages.Test2PluginUUID.devdoc
- perl536Packages.Workflow
- perl536Packages.Workflow.devdoc
- rt
- slic3r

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
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245193
base-commit: aee9bf8a55cb1862108abe692ff9faa23a2c74fc
