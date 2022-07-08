From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: init module
Date: Fri, 08 Jul 2022 01:38:26 +0000
Message-ID: <180598.rc916393619@nixpkgs.nixlore.dev>
In-Reply-To: <180598.patch.3ae83c60f4fc@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev> <180598.patch.3ae83c60f4fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598#discussion_r916393619
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/alps/default.nix b/pkgs/servers/alps/default.nix
> @@ -15,10 +15,21 @@ buildGoModule rec {
> [...]
> +  ];
> +
> +  postInstall = ''
> +    mkdir $public
> +    cp -r ./themes/ $public
> +    cp -r ./plugins/ $public
> +  '';
> +

```suggestion
  ldflags = [ "-X main.themesPath=${src}/themes" ];
```
