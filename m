From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Thu, 01 Sep 2022 21:47:33 +0000
Message-ID: <119132.rc961128389@nixpkgs.nixlore.dev>
In-Reply-To: <119132.patch.8c32950d01c5@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.patch.8c32950d01c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r961128389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,438 @@
> [...]
> +
> +      # Taken from here:
> +      # https://framagit.org/framasoft/mobilizon/-/blob/1.1.0/priv/templates/setup_db.eex
> +      script =
> +        let
> +          pgSu = "${pkgs.util-linux}/bin/runuser -u ${config.services.postgresql.superUser}";
> +          psql = "${pgSu} -- ${postgresql}/bin/psql";
> +        in

We can't use path here? How about inlining the let in?
