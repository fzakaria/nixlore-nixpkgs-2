From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Mon, 03 May 2021 09:39:36 +0000
Message-ID: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
According to the [Microsoft Visual Studio Marketplace Term of Use](https://cdn.vsassets.io/v/M146_20190123.39/_content/Microsoft-Visual-Studio-Marketplace-Terms-of-Use.pdf), VSCodium and editors other than the officially-built Visual Studio Code are prohibited from using "Marketplace Offerings" including extensions. These editors thus use the [Open VSX Registry](https://open-vsx.org/about) to provide extension searching/installation features instead of the [Visual Studio Marketplace](https://marketplace.visualstudio.com/vscode) .

~If applied, extensions will be downloaded from the Open VSX Registry by default to make them legally available to users of open-source vscode builds and other derived editors.~

This PR provides a framework to supply extensions from different registries. Four  registies, `vscode-marketplace`, `openvsx`, `upstream` and `standalone`, will be added.

Two nix-prefetch packages, `nix-prefetch-openvsx` and `nix-prefetch-vscode-mktplc` are included to make pre-fetching extensions. The output will be in JSON format similar to `nix-prefetch-github`.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121583
base-commit: 323786dc2b28bc80b7f3970ec69b4f32b01aead6
