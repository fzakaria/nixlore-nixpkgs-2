From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Wed, 18 Aug 2021 18:12:06 +0000
Message-ID: <128189.rc691493593@nixpkgs.nixlore.dev>
In-Reply-To: <128189.rc659192165@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.rc659192165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r691493593
X-GitHub-Login: c0deaddict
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

For simplicity sake, I would prefer `DynamicUser`, however I found another use case for the old-style users: mounting secrets with https://github.com/Mic92/sops-nix . In the current implementation of this service that is not yet possible, but it can be extended that way (by having the `configFile` at a fixed location, say `/etc/nats/nats-server.conf`, and then symlinking the secret part of the config to the `sops-nix` secret location).

With that in mind I would like to keep the current implementation. If there is a good design pattern to have the sysadmin choose `DynamicUser` over old-style users that would be even better.
