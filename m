From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx-sso: use buildGoModule
Date: Wed, 08 Jun 2022 15:51:20 +0000
Message-ID: <176910.rc892558663@nixpkgs.nixlore.dev>
In-Reply-To: <176910.rc892470531@nixpkgs.nixlore.dev>
References: <176910@nixpkgs.nixlore.dev> <176910.rc892470531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176910#discussion_r892558663
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nginx-sso/default.nix b/pkgs/servers/nginx-sso/default.nix
> @@ -1,19 +1,24 @@
> [...]
> -    sha256 = "0z5h92rpr1rcfk11ggsb9w4ipg93fcb9byll7vl4c0mfcqkpm2dr";
> +    rev = "v${version}";
> +    sha256 = "sha256-uYl6J2auAkboPpT6lRZzI70bCU9LvxfCdCyHfLNIsHw=";
>    };
>  
> +  vendorSha256 = null;
> +
> +  doCheck = false;

Seems like `buildGoPackages` didn't invoke tests at all before because the [change to `go vet`](https://go.dev/doc/go1.15#vet) was introduced a long time ago.
