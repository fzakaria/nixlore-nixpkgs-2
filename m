From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Mon, 27 Mar 2023 00:39:07 +0000
Message-ID: <207194.rc1148685880@nixpkgs.nixlore.dev>
In-Reply-To: <207194.patch.51c5aae874bb@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.patch.51c5aae874bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1148685880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
> @@ -0,0 +1,472 @@
> [...]
> +        "catch_workers_output" = "yes";
> +      } // cfg.poolConfig;
> +    };
> +
> +    systemd.services.phpfpm-pixelfed.after = [ "pixelfed-data-setup.service" ];
> +    systemd.services.phpfpm-pixelfed.requires =
> +      [ "pixelfed-horizon.service" "pixelfed-data-setup.service" ]
> +      ++ (lib.optional cfg.database.createLocally dbService)

Those () are optional
