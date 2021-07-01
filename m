From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvm_12: fix cross
Date: Thu, 01 Jul 2021 14:24:00 +0000
Message-ID: <128888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128888
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Previously, the linker would be asked to link llvm-config (which is built for the build system\*) against the host system's ncurses, by absolute path, resulting in a failed build.  I've added a patch to fix LLVM and have it link against the appropriate curses library by name instead, so that it'll use the normal Nixpkgs logic for library discovery.

But unfortunately, that's not the whole story, because I couldn't get the linker to actually look in the right place using normal Nixpkgs ways of specifying dependencies.  The build cc wrapper doesn't add the -L flag for the build ncurses if it's in nativeBuildInputs of pkgsBuildBuild.  So in addition to my LLVM patch, I've also had to use the rather obscure platform-specific `NIX_LDFLAGS_*` override variable, to get the build system linker to look in the right place for ncurses.

I'm opening this PR as a draft because I'm not happy with my solution here.  I don't like that it requires both a patch to LLVM _and_ the use of an override mechanism that is only used in one other place in Nixpkgs.  I wouldn't feel confident trying to upstream my LLVM patch when even after the patch we still need weird hacks like this, so I'm hoping somebody can help me figure out how to get rid of them.  I don't understand why `depsBuildBuild = [ ncurses ]` isn't all we need (in conjunction with my LLVM patch).

\* I'm using Nixpkgs/GNU terminology here, not LLVM terminology.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/128888
base-commit: e59bf54b2dc7d87c10d6904b89282776dc9a5d97
