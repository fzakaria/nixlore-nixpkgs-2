From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 20 Jul 2022 15:30:35 +0000
Message-ID: <162484.rc925753436@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc892829571@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc892829571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r925753436
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +      };
> +      # root is required to function in nixos .
> +      # port 81 is set to default to allow nginx to reverse proxy into keter,
> +      # so that nginx can do ssl management.
> +      # You want that ip-from-header in the nginx setup case
> +      # so it's not set to 127.0.0.1.
> +      # Keep in mind root is overwritten by keterRoot.
> +      # which is required for the nix derivation.

You can also run keter without nginx, but at our company we did it with nginx because ssl was already setup for that.
