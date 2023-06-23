From: "adrianord" <adrianord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `vscode-eslint-language-server` missing from `vscode-langservers-extracted`
Date: Fri, 23 Jun 2023 18:06:46 +0000
Message-ID: <239425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239425
X-GitHub-Login: adrianord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Prior to `vscode-langservers-extracted` being repackaged in this PR https://github.com/NixOS/nixpkgs/pull/234888, a binary called `vscode-eslint-language-server` was exposed. 
This is the binary/lsp that is used by neovim lspconfig by default https://github.com/neovim/nvim-lspconfig/blob/master/lua/lspconfig/server_configurations/eslint.lua#L47

I see in the PR that eslint wasn't in scope because of the need for `vscode-eslint`, but what else can be done?

### Steps To Reproduce
Steps to reproduce the behavior:
1. use `nixos-unstable`
2. add nodePackages.vscode-langservers-extracted to home.packages
3. switch
4. try to find `vscode-eslint-language-server`

### Expected behavior
`vscode-eslint-language-server` should be an accessible binary on `$PATH`

### Notify maintainers

@Lord-Valen 
@SuperSandro2000 
@malob 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixpkgs"`
 - channels(aordonez): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239425
