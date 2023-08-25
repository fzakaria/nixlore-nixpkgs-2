From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] healthchecks: add DB, DB_NAME and support for several _FILE options
Date: Fri, 25 Aug 2023 17:29:11 +0000
Message-ID: <251323.rc1305948205@nixpkgs.nixlore.dev>
In-Reply-To: <251323.patch.7f5e8a01137b@nixpkgs.nixlore.dev>
References: <251323@nixpkgs.nixlore.dev> <251323.patch.7f5e8a01137b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251323#discussion_r1305948205
X-GitHub-Login: SuperSandro2000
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

Was that the default before? I think using healthcheck would be more descriptive.
