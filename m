From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: use optionalString
Date: Tue, 20 Oct 2020 14:29:52 +0000
Message-ID: <101104.rc508558630@nixpkgs.nixlore.dev>
In-Reply-To: <101104.patch.046c80ffb67d@nixpkgs.nixlore.dev>
References: <101104@nixpkgs.nixlore.dev> <101104.patch.046c80ffb67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101104#discussion_r508558630
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -81,27 +77,24 @@ let
> [...]
> -        go mod vendor
> -      fi
> +    '' + lib.optionalString (runVend == true) ''
> +      echo "running 'vend' to rewrite vendor folder"
> +      ${vend}/bin/vend
> +    '' + lib.optionalString (runVend != true) ''
> +      go mod vendor
> +    '' + ''

It seems like string interpolation would be nice here.
