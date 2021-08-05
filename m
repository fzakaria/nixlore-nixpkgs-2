From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode: remove default sourceExecutableName
Date: Thu, 05 Aug 2021 14:16:55 +0000
Message-ID: <132788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132788
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generic.nix sets it to executableName by default if not set
if set, it prevents the correct sourceExecutableName being set for
-insiders

###### Motivation for this change
```
these 2 derivations will be built:
  /nix/store/3sr0qga6ilfh97mplnx5vdsik1bgz546-vscode-1.58.2.drv
  /nix/store/hpgkq20ms58lpfsjpgzz9gl652lppjpw-vscode-with-extensions-1.58.2.drv
building '/nix/store/3sr0qga6ilfh97mplnx5vdsik1bgz546-vscode-1.58.2.drv'...
unpacking sources
unpacking source archive /nix/store/ypc4f0yzf8kmgz38c33gh65c1kf2hjxc-VSCode_insiders.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1628111710 of file VSCode-linux-x64/resources/app/node_modules.asar
patching sources
glibPreInstallPhase
installing
sed: can't read /nix/store/g9w664m5wvmf99r0b7zlpq0cyhjlw9ky-vscode-1.58.2/bin/code-insiders: No such file or directory
error: builder for '/nix/store/3sr0qga6ilfh97mplnx5vdsik1bgz546-vscode-1.58.2.drv' failed with exit code 2;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/ypc4f0yzf8kmgz38c33gh65c1kf2hjxc-VSCode_insiders.tar.gz
       > source root is VSCode-linux-x64
       > setting SOURCE_DATE_EPOCH to timestamp 1628111710 of file VSCode-linux-x64/resources/app/node_modules.asar
       > patching sources
       > glibPreInstallPhase
       > installing
       > sed: can't read /nix/store/g9w664m5wvmf99r0b7zlpq0cyhjlw9ky-vscode-1.58.2/bin/code-insiders: No such file or directory
       For full logs, run 'nix log /nix/store/3sr0qga6ilfh97mplnx5vdsik1bgz546-vscode-1.58.2.drv'.
error: 1 dependencies of derivation '/nix/store/hpgkq20ms58lpfsjpgzz9gl652lppjpw-vscode-with-extensions-1.58.2.drv' failed to build
```
fails because bin/code-insiders is a dead symlink

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132788
base-commit: 5cfe8376cd3eb68727ee58c30c66a50843342403
