From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emacsPackages.tree-sitter: fix grammar/native executor
Date: Sat, 23 Apr 2022 19:47:03 +0000
Message-ID: <150239.c1107638773@nixpkgs.nixlore.dev>
In-Reply-To: <150239@nixpkgs.nixlore.dev>
References: <150239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150239#issuecomment-1107638773
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now also made it possible to customize which languages are linked by:
``` nix
emacs.pkgs.tree-sitter-langs.passthru.withPlugins (p: [ p.markdown ])
```
It's a trivial bit of elisp to make Emacs aware of this, for example:
```
(add-to-list 'tree-sitter-major-mode-language-alist '(markdown-mode . markdown))
```
Here is a more complete example of how to use it together with `withPackages`:
``` nix
let
  pkgs = import <nixpkgs> { };
in
pkgs.emacs.pkgs.withPackages(epkgs: [
  epkgs.tree-sitter
  epkgs.markdown-mode
  (epkgs.tree-sitter-langs.withPlugins(p: epkgs.tree-sitter-langs.plugins ++ [
    p.tree-sitter-markdown
  ]))
])
```
This plugin interface mimics the one for tree-sitter + neovim.
