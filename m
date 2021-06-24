From: "jmininger" <jmininger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: haskell/generic-builder: add benchmarkPhase
Date: Thu, 24 Jun 2021 11:58:57 +0000
Message-ID: <128012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128012
X-GitHub-Login: jmininger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I should be able to run haskell benchmarks as part of my nix-build (similarly to how i can run tests)
###### Things done
Added a benchmarkPhase to the generic-builder

This is currently WIP/Draft for two reasons: 
 1) I need to make the benchmark flags a bit more fine-grained (I'll probably just end up mimicking what `checkPhase` does)
 2) I am a bit concerned about the following scenario and wanted to discuss: 
 I'd imagine that there are codebases that have worked around this current limitation by enabling `doBenchmark` to add the `enable-benchmarks` flag to configuration, but then have their own custom benchmark phase (probably as a `postBuildPhase`. Upgrading nixpkgs would suddenly (and silently) run the benchmark 2x. So i guess my question is: How has haskell nixpkgs traditionally dealt with something like this in the past?

@cdepillabout : this is the pr we were talking about yesterday

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128012
base-commit: 9dde08d104a9ce3b22ad375b21d3270a7589fb7a
