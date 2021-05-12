From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aisleriot: changed updateScript
Date: Wed, 12 May 2021 11:38:30 +0000
Message-ID: <122701.rc630962041@nixpkgs.nixlore.dev>
In-Reply-To: <122701.rc630951167@nixpkgs.nixlore.dev>
References: <122701@nixpkgs.nixlore.dev> <122701.rc630951167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122701#discussion_r630962041
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/games/aisleriot/default.nix b/pkgs/desktops/gnome/games/aisleriot/default.nix
> @@ -61,9 +61,8 @@ stdenv.mkDerivation rec {
>    ];
>  
>    passthru = {
> -    updateScript = gnome.updateScript {
> -      packageName = pname;
> -      attrPath = "gnome.${pname}";
> +    updateScript = nix-update-script {
> +      attrPath = pname;

Ok I'll apply that change, I think we should still keep it under gnome for now, even though from what I see in the package definition, it can be built in a kde-frendly way.
