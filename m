From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: add withIcon/withNerdIcon options
Date: Wed, 20 Jan 2021 01:48:40 +0000
Message-ID: <110053.rc560619109@nixpkgs.nixlore.dev>
In-Reply-To: <110053.patch.209d2c531429@nixpkgs.nixlore.dev>
References: <110053@nixpkgs.nixlore.dev> <110053.patch.209d2c531429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110053#discussion_r560619109
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nnn/default.nix b/pkgs/applications/misc/nnn/default.nix
> @@ -19,7 +24,11 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [ readline ncurses ];
>  
> -  makeFlags = [ "DESTDIR=${placeholder "out"}" "PREFIX=" ];
> +  makeFlags = [
> +    "DESTDIR=${placeholder "out"}"
> +    "PREFIX="
> +  ] ++ optional withIcons [ "O_ICONS=1" ]
> +    ++ optional withNerdIcons [ "O_NERD=1" ];

`nnn` seems to have many more compile options: https://github.com/jarun/nnn/blob/master/Makefile#L14-L27. So maybe it would be better to have a `extraMakeFlags` instead.

I still end with this approach since this allowed me to do some assertions (if `O_ICONS` and `O_NERD` is both passed at the same time `O_ICONS` has preference and there is no warning or anything). And I think those two options is the most used by users (for example, in AUR there are three `nnn` packages, one for git, other for icons and other for nerd: https://aur.archlinux.org/packages/?O=0&K=nnn).
