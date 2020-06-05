From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Fri, 05 Jun 2020 06:03:30 +0000
Message-ID: <89453.rc435706784@nixpkgs.nixlore.dev>
In-Reply-To: <89453.patch.95be7b25be15@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev> <89453.patch.95be7b25be15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#discussion_r435706784
X-GitHub-Login: Mic92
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

I actually prefer the optionalString variant because it does not require every go build to have download `vend`.
