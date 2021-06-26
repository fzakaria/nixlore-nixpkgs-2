From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 19:47:50 +0000
Message-ID: <128189.rc659216598@nixpkgs.nixlore.dev>
In-Reply-To: <128189.rc659192165@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.rc659192165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659216598
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
> @@ -0,0 +1,174 @@
> [...]
> +        description = "User account under which NATS runs.";
> +      };
> +
> +      group = mkOption {
> +        type = types.str;
> +        default = "nats";
> +        description = "Group under which NATS runs.";
> +      };

Dealers choice I guess. We promote `DynamicUser` but sometimes that just doesn't work.

It would be nice if we had a good design pattern in options to specify dynamic use vs NixOS provided system user vs sysadmin provided user. Currently our pattern only adequately covers either the first option **or** the last two options.
