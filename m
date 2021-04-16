From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] oh-my-git: init at 0.6.4
Date: Fri, 16 Apr 2021 16:52:18 +0000
Message-ID: <119642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119642
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Add the package for @davidak's package request. Closes #112341. I played about half of the levels and there seem to be no problems running the game.

The godot export commands expects a copy of the godot export templates at `$HOME/.local/share/godot/templates/3.2.3.stable/...`. First i downloaded the zip archive from https://godotengine.org/download and copied the templates to the expected location. But the version of these export templates and the godot compiler need to be in sync.

Therefore i added `godot-export-templates` based on the `headless`/`server` package. Now the version of godot and the export templates are automatically in sync.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/xx9zihn59643p47b2qgyl05qxk4b8qrq-oh-my-git-0.6.4	 396.7M
/nix/store/hk6l3krh3aps7a6pkxbf6p1kp1zyvbc4-godot-export-templates-3.2.3	 391.6M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119642
base-commit: 38cef0ba3b4c215cf1d4d03d137c66d948bdf1be
