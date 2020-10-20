From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] vscode-extensions.vadimcn.vscode-lldb: 1.5.3 -> 1.6.1 and refactor
Date: Tue, 20 Oct 2020 14:07:58 +0000
Message-ID: <101179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101179
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

1. vscode-lldb expects a special patched lldb to correctly print rust types. Upstream lldb cannot correctly handle rust enums.
2. Bump version to 1.6.1 and sync compile options.
3. Refactor and simplify.
4. Add semi-automatic update script, which doesn't update patched lldb. Manual check is still required.

Tested to debug rust programs with vscodium. Pretty printers of `Option` and `Vec` both work.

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
  - 352.8M (Patched lldb takes 344.5M)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101179
base-commit: dc7101ddd91ab6f277357648fcb8611a2134d055
