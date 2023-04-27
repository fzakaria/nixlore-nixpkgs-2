From: "sinkerine" <sinkerine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zplug: update the output path
Date: Thu, 27 Apr 2023 03:30:34 +0000
Message-ID: <228284.rc1178588051@nixpkgs.nixlore.dev>
In-Reply-To: <228284.rc1177568021@nixpkgs.nixlore.dev>
References: <228284@nixpkgs.nixlore.dev> <228284.rc1177568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228284#discussion_r1178588051
X-GitHub-Login: sinkerine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zplug/default.nix b/pkgs/shells/zsh/zplug/default.nix
> @@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
>    dontPatch = true;
>  
>    installPhase = ''
> -    mkdir -p $out
> -    cp -r $src/* $out/
> +    mkdir -p $out/share/zplug
> +    cp -r $src/* $out/share/zplug/

Good point. Done. `bin` is added to `/share/zplug/bin` instead of `/bin` because it will be added to `$PATH` via `$ZPLUG_ROOT/bin` in [zplug//base/core/core.zsh](https://github.com/zplug/zplug/blob/ac6c2a3e9eea6a488d96d98c752ef887e7d5aae3/base/core/core.zsh#L135).

I refer to the [AUR zplug package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=zplug) for the file list to copy.
