From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Fri, 01 Oct 2021 12:01:36 +0000
Message-ID: <139174.rc720186625@nixpkgs.nixlore.dev>
In-Reply-To: <139174.rc720145317@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.rc720145317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r720186625
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -0,0 +1,176 @@
> [...]
> +    };
> +
> +    # TODO: make this configurable
> +    systemd.services.lemmy-postgresql = mkIf cfg.initialisePostgres {
> +      after = [ "postgresql.service" ];
> +      bindsTo = [ "postgresql.service" ];
> +      requiredBy = [ "lemmy.service" ];
> +      partOf = [ "lemmy.service" ];

I hadn't verified, thank you for reminding me
https://www.freedesktop.org/software/systemd/man/systemd.unit.html#PartOf=
It looks correct however.
