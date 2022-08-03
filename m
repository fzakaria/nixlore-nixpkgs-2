From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Wed, 03 Aug 2022 21:13:30 +0000
Message-ID: <185039.rc937143492@nixpkgs.nixlore.dev>
In-Reply-To: <185039.rc937088885@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev> <185039.rc937088885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#discussion_r937143492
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

one common solution is to have default settings for a number of service accounts (eg `patroni`, `patroni-postgres`, etc) that are created unless the defaults are changed, and used in the configuration where a user/group is required. for this you probably don't need the fixed uid assignment, so merely adding a few user options to the config and creating them unless changed from the default should be quite good.
