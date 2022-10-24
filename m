From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Mon, 24 Oct 2022 22:09:08 +0000
Message-ID: <197613.rc1003815439@nixpkgs.nixlore.dev>
In-Reply-To: <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1003815439
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/coder.nix b/nixos/modules/services/web-apps/coder.nix
> @@ -0,0 +1,165 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.coder = let
> +      # see https://github.com/coder/coder/issues/4731
> +      pgCtl = pkgs.writeScript "pg_ctl" ''
> +        #!${pkgs.bash}/bin/bash
> +
> +        exec ${pkgs.postgresql_14}/bin/pg_ctl "$@" -o '--unix_socket_directories=${cfg.homeDir}'

That's weird. I saw the issue but I don't understand why we should do that. Postgres should get launched through this service. 

The `postresql` module has a socket in `/run/postgresql` by default. But regardless of that it's up to the user whether to us a socket or connect by IP.
