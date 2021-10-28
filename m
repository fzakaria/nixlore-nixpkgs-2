From: "oppiliappan" <oppiliappan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] statix: init at 0.3.1; vimPlugins.statix: init at 0.1.0
Date: Thu, 28 Oct 2021 03:10:27 +0000
Message-ID: <143064.rc737988221@nixpkgs.nixlore.dev>
In-Reply-To: <143064.patch.19fec7306e6f@nixpkgs.nixlore.dev>
References: <143064@nixpkgs.nixlore.dev> <143064.patch.19fec7306e6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143064#discussion_r737988221
X-GitHub-Login: oppiliappan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -527,6 +528,16 @@ self: super: {
>      '';
>    });
>  
> +  statix = buildVimPluginFrom2Nix {
> +    inherit (statix) pname version src meta;

I am tracking the version of the vim plugin separately, and it is currently at v0.1.0, so perhaps this line could be:
```suggestion
    inherit (statix) pname src meta;
    version = "v0.1.0";
```
