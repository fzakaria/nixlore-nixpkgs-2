From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-textobj-entire: init at 2018-01-19
Date: Mon, 18 Jan 2021 18:49:54 +0000
Message-ID: <104856.rc559747960@nixpkgs.nixlore.dev>
In-Reply-To: <104856.patch.45a12413799d@nixpkgs.nixlore.dev>
References: <104856@nixpkgs.nixlore.dev> <104856.patch.45a12413799d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104856#discussion_r559747960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -645,6 +645,16 @@ self: super: {
> [...]
>    });
> +
> +  vim-textobj-entire = super.vim-textobj-entire.overrideAttrs(old: {
> +    dependencies = with super; [ vim-textobj-user ];
> +    meta = {
> +      description = "Text objects to select the entire buffer";
> +      homepage = "https://www.vim.org/scripts/script.php?script_id=2610";
> +      maintainers = with stdenv.lib.maintainers; [ farlion ];

```suggestion
      maintainers = with lib.maintainers; [ farlion ];
```
