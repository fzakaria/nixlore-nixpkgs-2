From: "phfroidmont" <phfroidmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Wed, 03 Aug 2022 20:50:48 +0000
Message-ID: <185039.rc937127173@nixpkgs.nixlore.dev>
In-Reply-To: <185039.rc937088885@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev> <185039.rc937088885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#discussion_r937127173
X-GitHub-Login: phfroidmont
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

I basically copied this from the PostgreSQL module.
It would be nice for this to be configurable but at the same time I like the ability to do `sudo -u postgres psql`  (maybe this is why it is done this way in the PostgreSQL module).
Either way I don't mind changing this but I'm not sure what to do exactly. Maybe creating `patroni` as a service user and let people create `postgres` user on their own if they want to?
