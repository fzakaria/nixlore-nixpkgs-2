From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jrsonnet: install shell completions
Date: Fri, 08 Oct 2021 09:28:38 +0000
Message-ID: <140958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140958
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Have shell completions installed.

###### Things done

Added the completions for bash, zsh and fish to postInstall, both for jrsonnet and the jsonnet symlink.

Verified the output:
```
$ ls -l /nix/store/nhn8hsg67rvraz04wyn9m5gimknsd015-jrsonnet-0.4.2/share/*/* 
/nix/store/nhn8hsg67rvraz04wyn9m5gimknsd015-jrsonnet-0.4.2/share/bash-completion/completions:
total 16
-r--r--r-- 4 root root 5202 Jan  1  1970 jrsonnet.bash
-r--r--r-- 4 root root 5196 Jan  1  1970 jsonnet.bash

/nix/store/nhn8hsg67rvraz04wyn9m5gimknsd015-jrsonnet-0.4.2/share/fish/vendor_completions.d:
total 16
-r--r--r-- 2 root root 4243 Jan  1  1970 jrsonnet.fish
-r--r--r-- 2 root root 4212 Jan  1  1970 jsonnet.fish

/nix/store/nhn8hsg67rvraz04wyn9m5gimknsd015-jrsonnet-0.4.2/share/zsh/site-functions:
total 16
-r--r--r-- 2 root root 5810 Jan  1  1970 _jrsonnet
-r--r--r-- 2 root root 5803 Jan  1  1970 _jsonnet
```
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140958
base-commit: be4d1ca79c85cf42b35a71e9138ff8e32153c408
