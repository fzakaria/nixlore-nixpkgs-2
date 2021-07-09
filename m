From: "tomcur" <tomcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] rPackages.R_cache: fix build
Date: Fri, 09 Jul 2021 11:05:50 +0000
Message-ID: <129746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129746
X-GitHub-Login: tomcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable R.cache checks as it tries to write to home folder storage in its tests.

###### Motivation for this change

Prior to this change the build fails with:
```
$ nix-build -A rPackages.R_cache
this derivation will be built:
  /nix/store/35wf9bdk9pnfi53b7vsh85ky25ny749p-r-R.cache-0.15.0.drv
...
* installing *source* package 'R.cache' ...
...
Warning in normalizePath("~") :
  path[1]="/homeless-shelter": No such file or directory
Error: package or namespace load failed for 'R.cache':
 .onLoad failed in loadNamespace() for 'R.cache', details:
  call: mkdirs.default(parent, mustWork = mustWork, maxTries = maxTries,
  error: Failed to create directory (tried 5 times), most likely because of lack of file permissions (directory '' exists but nothing beyond): /homeless-shelter
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129746
base-commit: 40f95ae12ac630b76e8f4aa2d378fd2f2a959ff5
