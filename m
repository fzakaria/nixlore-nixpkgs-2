From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qtile: fixes
Date: Tue, 05 Apr 2022 19:06:40 +0000
Message-ID: <167381.rc843169187@nixpkgs.nixlore.dev>
In-Reply-To: <167381.patch.f8002a6687c5@nixpkgs.nixlore.dev>
References: <167381@nixpkgs.nixlore.dev> <167381.patch.f8002a6687c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167381#discussion_r843169187
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
> @@ -7,19 +7,34 @@ let
> [...]
>      }];
>  
> -    environment.systemPackages = [ pkgs.qtile ];
> +    environment.systemPackages = [
> +      # pkgs.qtile is currently a buildenv of qtile and its dependencies.
> +      # For userland commands, we want the underlying package so that
> +      # packages such as python don't bleed into userland and overwrite intended behavior.
> +      (pkgs.qtile.unwrapped or pkgs.qtile)

shouldn't this use `cfg.package.unwrapped` as its first choice? (no idea, not using qtile)
