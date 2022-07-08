From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: init module
Date: Fri, 08 Jul 2022 09:23:29 +0000
Message-ID: <180598.rc916632152@nixpkgs.nixlore.dev>
In-Reply-To: <180598.patch.3ae83c60f4fc@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev> <180598.patch.3ae83c60f4fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598#discussion_r916632152
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/alps/default.nix b/pkgs/servers/alps/default.nix
> @@ -15,10 +15,26 @@ buildGoModule rec {
> [...]
> +  outputs = [
> +    "out"
> +    "public"
> +  ];
> +
> +  ldflags = [
> +    "-X main.themesPath=${src}/themes"
> +    "-X main.pluginsPath=${src}/plugins"

If we are still using the public output, this is more appropriate:
```suggestion
    "-X main.themesPath=${placeholder "public"}/themes"
    "-X main.pluginsPath=${placeholder "public"}/plugins"
```
And I have no experience with the plugins part, maybe you should test out its functionality to be sure.
