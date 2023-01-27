From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Postgrest Service
Date: Fri, 27 Jan 2023 22:56:58 +0000
Message-ID: <191201.rc1089527018@nixpkgs.nixlore.dev>
In-Reply-To: <191201.patch.d5bcbfe7149d@nixpkgs.nixlore.dev>
References: <191201@nixpkgs.nixlore.dev> <191201.patch.d5bcbfe7149d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191201#discussion_r1089527018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/postgrest.nix b/nixos/modules/services/networking/postgrest.nix
> @@ -0,0 +1,114 @@
> [...]
> +          if cfg.dbURI != null
> +          then cfg.dbURI
> +          else
> +            let credentials =
> +              if cfg.postgresPassword == null
> +              then cfg.postgresUser
> +              else "${cfg.postgresUser}:${cfg.postgresPassword}";
> +            in "postgres://${credentials}@${cfg.postgresHost}:${toString cfg.postgresPort}/${cfg.postgresDatabase}";

```suggestion
      script = let
        credentials = if cfg.postgresPassword == null then
          cfg.postgresUser
        else
          "${cfg.postgresUser}:${cfg.postgresPassword}";
        dbURI = if cfg.dbURI != null then
          cfg.dbURI
        else
          "postgres://${credentials}@${cfg.postgresHost}:${toString cfg.postgresPort}/${cfg.postgresDatabase}";
```

I tried to make this a bit less complex
