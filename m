From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] weblate: init at 4.13.1, add module
Date: Thu, 01 Sep 2022 21:15:29 +0000
Message-ID: <169797.rc961108035@nixpkgs.nixlore.dev>
In-Reply-To: <169797.rc961048867@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev> <169797.rc961048867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797#discussion_r961108035
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -0,0 +1,398 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "postgresql.service" ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        User = "postgres";
> +        Group = "postgres";
> +        ExecStart = ''
> +          ${pkgs.postgresql}/bin/psql weblate -c "CREATE EXTENSION IF NOT EXISTS pg_trgm"

(Do note that it may provide access to the postgres user anyway because if someone can do arbitrary `CREATE EXTENSION`, they may be able to load their own ext and do bad stuff, the `postgres` solution is not that bad.)
