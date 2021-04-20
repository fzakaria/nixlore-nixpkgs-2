From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: prefer self over super and, add dependencies for completion-*, gitsigns-nvim, and telescope-* plugins
Date: Tue, 20 Apr 2021 21:55:15 +0000
Message-ID: <119977.rc617059308@nixpkgs.nixlore.dev>
In-Reply-To: <119977.patch.6ba509461223@nixpkgs.nixlore.dev>
References: <119977@nixpkgs.nixlore.dev> <119977.patch.6ba509461223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119977#discussion_r617059308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -415,10 +427,15 @@ self: super: {
> [...]
>  
>    telescope-frecency-nvim = super.telescope-frecency-nvim.overrideAttrs (old: {
> -    dependencies = [ self.sql-nvim ];
> +    dependencies = [ self.sql-nvim self.telescope-nvim ];
> +  });
> +
> +  telescope-fzf-writer-nvim = super.telescope-fzf-writer-nvim.overrideAttrs (old: {
> +    dependencies = [ self.telescope-nvim ];

```suggestion
    dependencies = with super; [ telescope-nvim ];
```
