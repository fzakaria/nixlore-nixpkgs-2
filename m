From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] weblate: init at 4.13.1, add module
Date: Thu, 01 Sep 2022 19:56:35 +0000
Message-ID: <169797.rc961048867@nixpkgs.nixlore.dev>
In-Reply-To: <169797.patch.58e74f16fd94@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev> <169797.patch.58e74f16fd94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797#discussion_r961048867
X-GitHub-Login: jtojnar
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

This looks pretty invasive but not sure what else to do. According to https://www.postgresql.org/docs/current/pgtrgm.html, it might not be necessary to run it as postgres user.
