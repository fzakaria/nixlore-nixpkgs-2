From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] murmur: Deprecate old name
Date: Wed, 19 Jan 2022 08:04:35 +0000
Message-ID: <140147.rc787440625@nixpkgs.nixlore.dev>
In-Reply-To: <140147.rc787108079@nixpkgs.nixlore.dev>
References: <140147@nixpkgs.nixlore.dev> <140147.rc787108079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140147#discussion_r787440625
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mumble-server.nix b/nixos/modules/services/networking/mumble-server.nix
> @@ -3,18 +3,18 @@
> [...]
>  let
> -  cfg = config.services.murmur;
> +  cfg = config.services.mumble-server;
>    forking = cfg.logFile != null;
> -  configFile = pkgs.writeText "murmurd.ini" ''
> -    database=/var/lib/murmur/murmur.sqlite
> +  configFile = pkgs.writeText "mumble-server.ini" ''
> +    database=/var/lib/mumble-server/mumble-server.sqlite

It does. I will let this depend on the `stateVersion`, as @K900 suggested. So people will have some time for migration.
