From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvim teal maker
Date: Mon, 26 Dec 2022 00:09:55 +0000
Message-ID: <207759.rc1057011662@nixpkgs.nixlore.dev>
In-Reply-To: <207759.patch.58387066c535@nixpkgs.nixlore.dev>
References: <207759@nixpkgs.nixlore.dev> <207759.patch.58387066c535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207759#discussion_r1057011662
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -673,6 +673,10 @@ self: super: {
>      dependencies = with self; [ plenary-nvim ];
>    });
>  
> +  nvim-teal-maker = super.nvim-teal-maker.overrideAttrs (old: {
> +    buildInputs = [ luaPackages.cyan luaPackages.tl ];

I don't think this works as expected, I get this when trying to run `TealBuild`, you might have to patch stuff like this: https://github.com/svermeulen/nvim-teal-maker/blob/4d7ef05fa47de4bd9d02c4578d66b7cdc6848807/lua/tealmaker/init.lua#L85

> E5108: Error executing lua ...vimPackages/start/nvim-teal-maker/lua/tealmaker/init.lua:149: Could not find 'cyan' on path.  This is necessary to build teal files
