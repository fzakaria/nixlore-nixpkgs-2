From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 26 Apr 2021 12:03:19 +0000
Message-ID: <119132.rc620231098@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc619925506@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc619925506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r620231098
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,358 @@
> [...]
> +      ":tzdata".":data_dir" = "/var/lib/mobilizon/tzdata/";
> +    };
> +
> +    # This somewhat follows upstream's systemd service here:
> +    # https://framagit.org/framasoft/mobilizon/-/blob/master/support/systemd/mobilizon.service
> +    systemd.services.mobilizon = {
> +      description = "Mobilizon federated organization and mobilization platform";
> +

I don't think this is needed, the mobilizon-postgresql service specifies that it is wanted by, and should run before the mobilizon service, and that it must run after the postgresql service started. It also allows for the mobilizon service not to depend on postgresql if the user configured a non-local postgres. I could add `after = mkIf isLocalPostgres [ "postgresql.service" ];` if you think this makes things clearer, though.
