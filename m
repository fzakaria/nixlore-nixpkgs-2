From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Wed, 03 Aug 2022 20:10:00 +0000
Message-ID: <185039.rc937088885@nixpkgs.nixlore.dev>
In-Reply-To: <185039.patch.c13d9d0f2387@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev> <185039.patch.c13d9d0f2387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#discussion_r937088885
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
> @@ -0,0 +1,249 @@
> [...]
> +      watchdog = mkIf cfg.watchdog {
> +        mode = "required";
> +        device = "/dev/watchdog";
> +        safety_margin = 5;
> +      };
> +    };
> +
> +    users.users.postgres =

this ought to be configurable, not hardcoded. reusing the postgres uid also clashes with running a non-HA database on the same host for any reason. `isSystemUser` should be set for service users, shells and homedirs should not be set unless absolutely necessary
