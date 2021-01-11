From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: migrate to use AppImage
Date: Mon, 11 Jan 2021 16:01:11 +0000
Message-ID: <109020.rc555156748@nixpkgs.nixlore.dev>
In-Reply-To: <109020.patch.530f90d8625a@nixpkgs.nixlore.dev>
References: <109020@nixpkgs.nixlore.dev> <109020.patch.530f90d8625a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109020#discussion_r555156748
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

Opening links in browser are not working (tested in `rambox`), but I don't know if they worked in `master` or not. The only thing that the old derivation had that seems related is `xdg_utils`, but even adding it here doesn't work it seems.

Some help would be appreciated.
