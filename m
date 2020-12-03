From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kodi: accept plugins without extraRuntimeDependencies
Date: Thu, 03 Dec 2020 01:22:04 +0000
Message-ID: <105741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105741
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Certain `kodi` plugins that you can install imperatively from within `kodi` itself have `python` dependencies which must be in `PYTHONPATH`. For example, the [plugin.video.netflix](https://github.com/CastagnaIT/plugin.video.netflix) plugin requires `pycryptodomex`. Sure, this PR may be considered a tiny bit hacky, but I thought pushing these `python` dependencies into `kodi` via the `plugins` directive seemed reasonable :man_shrugging:
```
kodi.override { plugins = with kodiPlugins; [ python2Packages.pycryptodomex ]; }'
```
Without this PR I have to hack in the `extraRuntimeDependencies` like so:
```
kodi.override { plugins = with kodiPlugins; [ (python2Packages.pycryptodomex // { extraRuntimeDependencies = []; }) ]; }'
```
###### Things done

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105741
base-commit: 258bc1beb04dce63a5c54569497d4b4df11d1b6e
