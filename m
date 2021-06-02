From: "kittywitch" <kittywitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wezterm: Add terminfo output
Date: Wed, 02 Jun 2021 02:38:40 +0000
Message-ID: <125320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125320
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As part of wezterm's documentation, the usage of terminfo to enable specific features (curly and coloured underlines) for it is mentioned [here](https://wezfurlong.org/wezterm/faq.html#how-do-i-enable-undercurl-curly-underlines). To use this terminfo, in configuration a user must have (at least as a minimal config, potentially placed at `$XDG_CONFIG_HOME/wezterm/wezterm.lua`):
```lua
local wezterm = require 'wezterm';

return {
	term = "wezterm",
}
```
Alternatively, the TERM variable may be overrode as specified in the documentation.

This change installs that terminfo automatically and provides it as an output.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125320
base-commit: b21b75786db414da726a03e32a1892e97470aa97
