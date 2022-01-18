From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] murmur: Deprecate old name
Date: Tue, 18 Jan 2022 20:02:34 +0000
Message-ID: <140147.rc787108079@nixpkgs.nixlore.dev>
In-Reply-To: <140147.patch.8c619d1a1cb2@nixpkgs.nixlore.dev>
References: <140147@nixpkgs.nixlore.dev> <140147.patch.8c619d1a1cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140147#discussion_r787108079
X-GitHub-Login: ldesgoui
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

Won't that break existing installations?
