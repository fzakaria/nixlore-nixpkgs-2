From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvim teal maker
Date: Mon, 26 Dec 2022 13:56:21 +0000
Message-ID: <207759.rc1057248620@nixpkgs.nixlore.dev>
In-Reply-To: <207759.rc1057011662@nixpkgs.nixlore.dev>
References: <207759@nixpkgs.nixlore.dev> <207759.rc1057011662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207759#discussion_r1057248620
X-GitHub-Login: teto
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

indeed, I had not tested it yet sry xD It works now. My recommendation for Integration with nvim is:
- tlconfig.lua should go in ~/.config/nvim (was not clear for me) 
- add `require("tealmaker").build_all(true) ` in your init.lua 

To make it work, https://github.com/teal-language/teal-types is needed too but integrating it is not yet straightforward. Might be better in a home-manager module (that's how I do it).
