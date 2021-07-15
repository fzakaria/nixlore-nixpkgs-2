From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: document plugins
Date: Thu, 15 Jul 2021 19:29:44 +0000
Message-ID: <130206.rc670749150@nixpkgs.nixlore.dev>
In-Reply-To: <130206.patch.f620722174e7@nixpkgs.nixlore.dev>
References: <130206@nixpkgs.nixlore.dev> <130206.patch.f620722174e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130206#discussion_r670749150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -154,6 +154,43 @@ in
> [...]
> +              )
> +            ];
> +          };
> +        };
> +      }
> +    )
> +  ];
> +}

```suggestion
{ pkgs, ... }:
{
  environment.systemPackages = [
    (pkgs.neovim.override {
      configure = {
        packages.myPlugins = with pkgs.vimPlugins; {
          start = [
            (nvim-treesitter.withPlugins (
              plugins: with plugins; [
                tree-sitter-nix
                tree-sitter-python
              ]
            ))
          ];
        };
      };
    })
  ];
}
```
