From: "kneitinger" <kneitinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] platformio: Enable shell completion generation
Date: Fri, 18 Dec 2020 07:43:46 +0000
Message-ID: <107137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107137
X-GitHub-Login: kneitinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The `platformio system completion install` command relies on the `click-completion` python package to derive completions from the current `click` argument logic. When this command is ran, it currently errors on pip exceptions. If a nix-shell is used to run this command with `click-completion` installed, shell completion is broken when outside of the nix-shell.

After this change:
```
$ platformio system completion install
PlatformIO CLI completion has been installed for zsh shell to /home/kyle/.zshrc
Please restart a current shell session.

# In new shell, showing `platformio project` completions
$ platformio<TAB>pro<TAB><TAB>
config  -- Show computed configuration
data    -- Dump data intended for IDE extensions/plugins
init    -- Initialize a project or update existing
```
###### Things done
- Add `click-completion` to python build's `propagatedBuildInputs`
- Remove `core.nix`'s unused `fetchpatch`

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107137
base-commit: d7b52849f8f9099e3affedf90090e78aebb984d5
