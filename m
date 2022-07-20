From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vrising-server: init
Date: Wed, 20 Jul 2022 14:21:44 +0000
Message-ID: <182206.rc925670430@nixpkgs.nixlore.dev>
In-Reply-To: <182206.patch.123da99814ed@nixpkgs.nixlore.dev>
References: <182206@nixpkgs.nixlore.dev> <182206.patch.123da99814ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182206#discussion_r925670430
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/vrising-server.nix b/nixos/modules/services/games/vrising-server.nix
> @@ -0,0 +1,171 @@
> [...]
> +        default = 9877;
> +        description = ''
> +          Query port for the server, will be added to allowedUDPPorts.
> +        '';
> +      };
> +
> +      hostSettings = mkOption {
> +        type = with types; attrsOf anything;

is it correct that these settings (and `gameSettings`) are plain json files? if so, take a look at `pkgs.formats.json` for both a better type and file generation functions. you may also want to turn this into a submodule using freeform types, that way you can define the port options as a required member of `hostSettings` without having to give up the "arbitrary anything else" aspect, and you can drop the warning as well (because they'll live in the same attrset)
