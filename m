From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: update
Date: Fri, 03 Feb 2023 13:23:51 +0000
Message-ID: <214352.c1415866787@nixpkgs.nixlore.dev>
In-Reply-To: <214352@nixpkgs.nixlore.dev>
References: <214352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214352#issuecomment-1415866787
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 

I think the breakage comes from the fact that the grammars and tree-sitter itself get updated independent of each other. So grammar A can work with tree-sitter 1.2.3 but silently break with tree-sitter 1.2.4. This can happen after a routine system update without any warning.

I use a fairly typical neovim config as a home-manager module. The tree-sitter plugins are managed by nix:

```nix
{
  plugin = (nvim-treesitter.withPlugins (_:
    with pkgs; [
      tree-sitter-grammars.tree-sitter-c
      tree-sitter-grammars.tree-sitter-cmake
      tree-sitter-grammars.tree-sitter-cpp
      tree-sitter-grammars.tree-sitter-latex
      tree-sitter-grammars.tree-sitter-lua
      tree-sitter-grammars.tree-sitter-python
    ]));
}
```
