From: "saserr" <saserr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] healthchecks: add DB, DB_NAME and support for several _FILE options
Date: Fri, 25 Aug 2023 17:49:57 +0000
Message-ID: <251323.rc1305970159@nixpkgs.nixlore.dev>
In-Reply-To: <251323.rc1305948205@nixpkgs.nixlore.dev>
References: <251323@nixpkgs.nixlore.dev> <251323.rc1305948205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251323#discussion_r1305970159
X-GitHub-Login: saserr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -143,8 +151,34 @@ in
> [...]
> +          };
> +
> +          DB_NAME = mkOption {
> +            type = types.str;
> +            default =
> +              if settings.config.DB == "sqlite"
> +              then "${cfg.dataDir}/healthchecks.sqlite"
> +              else "hc";

No, there was no default because sqlite path was used as the default value even if DB was postgres / mysql. I took this default from Healthchecks documentation (see https://healthchecks.io/docs/self_hosted_configuration/#DB_NAME).

What is the convention in nixpkgs: to use a better default value or to use the package's defaults?
