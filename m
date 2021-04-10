From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] blender: install with python3Packages.requests, fixes #97250
Date: Sat, 10 Apr 2021 08:23:50 +0000
Message-ID: <118987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118987
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes https://github.com/NixOS/nixpkgs/issues/97250.
Some popular add-ons need `python3Packages.requests` (eg. [BlenderBIM](https://blenderbim.org/)).
It could be provided with `nix-shell -p python3Packages.requests --run blender` because the wrapper only prepend to `PYTHONPATH` instead of setting it, but still it's a better user-experience to just have this dependency bundled by default.
There was also an attempt to wrap blender in a separate derivation in https://github.com/NixOS/nixpkgs/pull/97388 which could be resurrected.

###### Things done
`requests` can now be imported from the console and by add-ons, including its dependencies because `buildPythonPath` is now used.
I'm not setting `PYTHON_REQUESTS_PATH` because `WITH_PYTHON_INSTALL_REQUESTS=OFF`, and I guess setting `PYTHON_NUMPY_PATH` is useless as well but I'm not removing it, however `PYTHON_NUMPY_INCLUDE_DIRS` would likely still be needed because `WITH_PYTHON_NUMPY=ON`.

###### FIXME
When running the "Render presets thumbs" of the community module Archipack, the `No module named 'numpy'` error is still raised without my knowing why. That kind of error was previously mentioned here https://github.com/NixOS/nixpkgs/issues/82337 but believed to be fixed in https://github.com/NixOS/nixpkgs/pull/82341.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118987
base-commit: 4b9e672792739ceee37f5e5a5bd9fbc05a022df6
