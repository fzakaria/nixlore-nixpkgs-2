From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Sat, 06 Jun 2020 16:32:48 +0000
Message-ID: <89453.rc436281849@nixpkgs.nixlore.dev>
In-Reply-To: <89453.rc435706784@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev> <89453.rc435706784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#discussion_r436281849
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -88,6 +92,11 @@ let
>          exit 10
>        fi
>        go mod vendor
> +
> +      if [ ${vendFlag} == "true" ]; then
> +        echo running vend to rewrite vendor folder
> +        ${vend}/bin/vend -commands=download,vendor

I think I did this, let me know if my fix isn't what you intended.
