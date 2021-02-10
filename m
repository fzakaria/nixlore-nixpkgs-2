From: "f4814" <f4814@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/quake3-server: Init
Date: Wed, 10 Feb 2021 11:13:30 +0000
Message-ID: <111951.rc573643272@nixpkgs.nixlore.dev>
In-Reply-To: <111951.rc571455422@nixpkgs.nixlore.dev>
References: <111951@nixpkgs.nixlore.dev> <111951.rc571455422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111951#discussion_r573643272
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

Well, the copy in `/tmp` can be deleted after it has been added to the nix store. Also I guess that most deployments of this will be headless servers, where you can `nix-store --add-fixed ...` the files on your desktop and then `nix-copy-closure` the created nix store path to the server.
