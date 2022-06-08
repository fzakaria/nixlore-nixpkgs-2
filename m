From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx-sso: use buildGoModule
Date: Wed, 08 Jun 2022 14:38:51 +0000
Message-ID: <176910.rc892470531@nixpkgs.nixlore.dev>
In-Reply-To: <176910.patch.05cd1b7ecc8b@nixpkgs.nixlore.dev>
References: <176910@nixpkgs.nixlore.dev> <176910.patch.05cd1b7ecc8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176910#discussion_r892470531
X-GitHub-Login: delroth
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

Is this just because the tests weren't ran before, or are they actually broken right now? If they are broken, could you document so in a comment for future readers? Thanks!
