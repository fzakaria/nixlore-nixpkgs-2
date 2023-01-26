From: "jay-aye-see-kay" <jay-aye-see-kay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken tree-sitter-hcl/terraform grammar
Date: Thu, 26 Jan 2023 07:25:29 +0000
Message-ID: <211108.c1404638415@nixpkgs.nixlore.dev>
In-Reply-To: <211108@nixpkgs.nixlore.dev>
References: <211108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211108#issuecomment-1404638415
X-GitHub-Login: jay-aye-see-kay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: I misread the issue, this comment may be helpful generally, but is not relevant to this issue.

I had the same issue and tried the solution in your linked dotfiles - thanks for sharing, I hadn't figured out how to override ts parsers, so I appreciate having an example to copy off in future.

I then came across a [better solution to this problem that was merged in late last year](https://github.com/NixOS/nixpkgs/pull/198606)

I can see in your dotfiles you have the same line as I did https://github.com/pecigonzalo/dotFiles/blob/ab718c4b6dbf56057cbe3aa8033b617a21966c6d/nix/home/editor.nix#L90
 
You can change that to the syntax they suggest in the PR, but I prefer the slightly more verbose solution, as it can be extended with more parsers.

```nix
# original suggestion in docs
(pkgs.vimPlugins.nvim-treesitter.withPlugins (plugins: pkgs.tree-sitter.allGrammars))

# new suggestion in docs
pkgs.vimPlugins.nvim-treesitter.withAllGrammars

# alternative that can be extended
(pkgs.vimPlugins.nvim-treesitter.withPlugins (_: pkgs.vimPlugins.nvim-treesitter.allGrammars))
```
