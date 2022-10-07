From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 5.7.18, nixos/firefly-iii: init
Date: Fri, 07 Oct 2022 07:09:26 +0000
Message-ID: <184362.rc989750370@nixpkgs.nixlore.dev>
In-Reply-To: <184362.rc989749836@nixpkgs.nixlore.dev>
References: <184362@nixpkgs.nixlore.dev> <184362.rc989749836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184362#discussion_r989750370
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,438 @@
> [...]
> +      example = "/run/keys/firefly-iii-appkey";
> +      type = types.path;
> +    };
> +
> +    # PHP
> +    poolConfig = mkOption {
> +      type = with types; attrsOf (oneOf [ str int bool ]);
> +      default = {

This should ideally clear up the issue @timhae has pointed out, I think. Either that or (since I just noticed it) either one of:

- Change socket permissions at line 291 to `0666` instead.
- Change `listen.group` to `nginx`
