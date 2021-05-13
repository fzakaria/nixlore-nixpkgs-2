From: "berberman" <berberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode-extensions.WakaTime.vscode-wakatime: Fix path
Date: Thu, 13 May 2021 05:16:45 +0000
Message-ID: <122795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122795
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

WakaTime vscode extension now tries to find `wakatime-cli` executable which we don't provide, so the extension will download it and then fail.

Log from vscode developer tools:
```
[Extension Host] [WakaTime][DEBUG] Initializing WakaTime v4.0.9
[Extension Host] [WakaTime][DEBUG] Using standalone wakatime-cli.
[Extension Host] [WakaTime][DEBUG] Downloading wakatime-cli standalone...
 ERR EROFS: read-only file system, open '/home/berberman/.vscode/extensions/WakaTime.vscode-wakatime/wakatime-cli.zip': Error: EROFS: read-only file system, open '/home/berberman/.vscode/extensions/WakaTime.vscode-wakatime/wakatime-cli.zip'
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122795
base-commit: 9c0ca46a6d23883d883fedb9bfd51f286b0a0789
