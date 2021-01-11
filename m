From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: migrate to use AppImage
Date: Mon, 11 Jan 2021 16:22:56 +0000
Message-ID: <109020.rc555172597@nixpkgs.nixlore.dev>
In-Reply-To: <109020.rc555156748@nixpkgs.nixlore.dev>
References: <109020@nixpkgs.nixlore.dev> <109020.rc555156748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109020#discussion_r555172597
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/rambox.nix b/pkgs/applications/networking/instant-messengers/rambox/rambox.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  appimageContents = appimageTools.extractType2 {
> +    inherit name src;
> +  };
> +in appimageTools.wrapType2 rec {
> +  inherit name src meta;
> +
> +  extraPkgs = pkgs: with pkgs; [ xdg_utils ];

We could also merge it as is and open an issue to investigate it later.
