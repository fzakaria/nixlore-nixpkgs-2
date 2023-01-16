From: "pecigonzalo" <pecigonzalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken tree-sitter-hcl/terraform grammar
Date: Mon, 16 Jan 2023 16:36:19 +0000
Message-ID: <211108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211108
X-GitHub-Login: pecigonzalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Highlighting for `*.tf` files in Neovim is broken due to a split of the grammar. This seems to be due to a change in how the grammar is provided.

There is no permanent fix for now as far as I know, but I thought this might help others find the issue and not waste a lot of time until there is a new release in https://github.com/MichaHoffmann/tree-sitter-hcl

Workaround: https://github.com/pecigonzalo/dotFiles/blob/ab718c4b6dbf56057cbe3aa8033b617a21966c6d/nix/overlays/neovim.nix#L16-L22

### Steps To Reproduce
Steps to reproduce the behavior:
- Use `37b97ae3dd714de9a17923d004a2c5b5543dfa6d` nixpkg
- Configure Neovim and Treesitter with all grammars
- Open a `.tf` file

### Expected behavior
Syntax should be highlighted

### Additional context
- https://github.com/nvim-treesitter/nvim-treesitter/issues/4088

### Notify maintainers
@Profpatsch @oxalica 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.2.0, macOS 13.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/qvkzwk5awk8np49w7yd8alisl316l2dr-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211108
