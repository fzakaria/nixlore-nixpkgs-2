From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: prefer self over super and, add dependencies for completion-*, gitsigns-nvim, and telescope-* plugins
Date: Tue, 20 Apr 2021 21:55:32 +0000
Message-ID: <119977.rc617059468@nixpkgs.nixlore.dev>
In-Reply-To: <119977.patch.6ba509461223@nixpkgs.nixlore.dev>
References: <119977@nixpkgs.nixlore.dev> <119977.patch.6ba509461223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119977#discussion_r617059468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -125,15 +125,23 @@ self: super: {
> [...]
>    });
>  
> +  completion-buffers = super.completion-buffers.overrideAttrs (old: {
> +    dependencies = [ self.completion-nvim ];
> +  });
> +
>    completion-tabnine = super.completion-tabnine.overrideAttrs (old: {
> +    dependencies = [ self.completion-nvim ];

```suggestion
    dependencies = with super; [ completion-nvim ];
```
