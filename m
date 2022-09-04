From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless: Fix a few papercuts
Date: Sun, 04 Sep 2022 13:53:14 +0000
Message-ID: <189717.rc962318119@nixpkgs.nixlore.dev>
In-Reply-To: <189717.patch.f98011803ebb@nixpkgs.nixlore.dev>
References: <189717@nixpkgs.nixlore.dev> <189717.patch.f98011803ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189717#discussion_r962318119
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -17,9 +17,11 @@ let
>      GUNICORN_CMD_ARGS = "--bind=${cfg.address}:${toString cfg.port}";
>    } // (
>      lib.mapAttrs (_: toString) cfg.extraConfig
> -  ) // (optionalAttrs enableRedis {
> +  ) // optionalAttrs (config.time.timeZone != null) {
> +    PAPERLESS_TIMEZONE = lib.mkDefault config.time.timeZone;

Must be `PAPERLESS_TIME_ZONE`.
