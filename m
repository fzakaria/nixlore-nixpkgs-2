From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vrising-server: init
Date: Wed, 20 Jul 2022 14:21:41 +0000
Message-ID: <182206.rc925670372@nixpkgs.nixlore.dev>
In-Reply-To: <182206.patch.123da99814ed@nixpkgs.nixlore.dev>
References: <182206@nixpkgs.nixlore.dev> <182206.patch.123da99814ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182206#discussion_r925670372
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/vrising-server.nix b/nixos/modules/services/games/vrising-server.nix
> @@ -0,0 +1,171 @@
> [...]
> +          Will be created as subdirectory of <literal>/var/lib/</literal>.
> +        '';
> +      };
> +
> +      passwordFile = mkOption {
> +        type = types.path;
> +        description = ''
> +          File that contains the password for the server.

opening ports automatically is frowned upon. only sshd is allowed that luxury, other services are expected to open ports only if an `openPorts` (or similar) option is set.
