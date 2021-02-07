From: "f4814" <f4814@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/quake3-server: Init
Date: Sun, 07 Feb 2021 12:42:39 +0000
Message-ID: <111951.rc571611045@nixpkgs.nixlore.dev>
In-Reply-To: <111951.rc571455422@nixpkgs.nixlore.dev>
References: <111951@nixpkgs.nixlore.dev> <111951.rc571455422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111951#discussion_r571611045
X-GitHub-Login: f4814
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/quake3-server.nix b/nixos/modules/services/games/quake3-server.nix
> @@ -0,0 +1,95 @@
> [...]
> +        type = types.lines;
> +        default = "";
> +        description = ''
> +          Extra configuration options.
> +        '';
> +      };
> +
> +      baseq3 = mkOption {

The baseq3 directory is around 500Mb, duplicating those is a absolute no-go for me. IMO using a path is not as good of an option because - as discussed above - using a path would force us to move the configuration files out of the nix store. Keeping everything on the nix store guarantees that all files are in a state we expect. (There are possibilities to alter config files from the server, currently they just silently fail. If they succeed we have to reset the server configuration each restart to have a reproducible system)
