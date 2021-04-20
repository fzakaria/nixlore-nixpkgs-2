From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: prefer self over super and, add dependencies for completion-*, gitsigns-nvim, and telescope-* plugins
Date: Tue, 20 Apr 2021 21:55:03 +0000
Message-ID: <119977.rc617059186@nixpkgs.nixlore.dev>
In-Reply-To: <119977.patch.6ba509461223@nixpkgs.nixlore.dev>
References: <119977@nixpkgs.nixlore.dev> <119977.patch.6ba509461223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119977#discussion_r617059186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -442,6 +459,18 @@ self: super: {
> [...]
> +  });
> +
> +  telescope-symbols-nvim = super.telescope-symbols-nvim.overrideAttrs (old: {
> +    dependencies = [ self.telescope-nvim ];
> +  });
> +
> +  telescope-z-nvim = super.telescope-z-nvim.overrideAttrs (old: {
> +    dependencies = [ self.telescope-nvim ];

```suggestion
    dependencies = with super; [ plenary-nvim popup-nvim ];
  });

  telescope-symbols-nvim = super.telescope-symbols-nvim.overrideAttrs (old: {
    dependencies = with super; [ telescope-nvim ];
  });

  telescope-z-nvim = super.telescope-z-nvim.overrideAttrs (old: {
    dependencies = with super; [ telescope-nvim ];
```
