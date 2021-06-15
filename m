From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.tf-models-official: init at 2.4.0
Date: Tue, 15 Jun 2021 00:19:41 +0000
Message-ID: <126898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126898
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- [x] <del>tensorflow-metadata :heavy_check_mark:</del>
- [x] <del>tensorflow-datasets :heavy_check_mark:</del>
- [ ] tensorflow-addons :zap:
- [ ] tf-models-official :question:

This is WIP and I have run into an issue with tensorflow-addons and I'm looking for ideas.
```
❯ nom-build -A python3Packages.tensorflow-addons
these derivations will be built:
  /nix/store/9rksf8n8ah0fdrpi7qalgdx29hqnb3g2-python3.8-tensorflow-addons-0.12.1.drv
building '/nix/store/9rksf8n8ah0fdrpi7qalgdx29hqnb3g2-python3.8-tensorflow-addons-0.12.1.drv' on 'ssh://hexa@phoibe.cysec.de'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing wheel setup hook
Using wheelUnpackPhase
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
unpacking sources
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
Executing pipInstallPhase
/build/dist /build
Processing ./tensorflow-addons-0.12.1-py2.py3-none-any.whl
Requirement already satisfied: typeguard>=2.7 in /nix/store/i72xh69zlnhhfbyzgbnr55df1qg3r12l-python3.8-typeguard-2.12.0/lib/python3.8/site-packages (from tensorflow==addons) (2.12.0)
Installing collected packages: tensorflow
  Attempting uninstall: tensorflow
    Found existing installation: tensorflow 2.4.0
    Uninstalling tensorflow-2.4.0:
ERROR: Could not install packages due to an OSError: [Errno 13] Permission denied: '/nix/store/vk0pfraxv7ad5xbnyldvr6kfjsxi3p43-python3.8-tensorflow-2.4.0/bin/estimator_ckpt_converter'
Consider using the `--user` option or check the permissions.

builder for '/nix/store/9rksf8n8ah0fdrpi7qalgdx29hqnb3g2-python3.8-tensorflow-addons-0.12.1.drv' failed with exit code 1
```
The tensorflow dependency isn't specified upstream, but it requires tensorflow during the test phase, so they kinda leave you with the choice of tensorflow flavor.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126898
base-commit: b4f94f8d087d45d081eebde0f68fea7f79372ac7
