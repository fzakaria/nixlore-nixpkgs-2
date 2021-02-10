From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/quake3-server: Init
Date: Wed, 10 Feb 2021 01:21:37 +0000
Message-ID: <111951.rc573373509@nixpkgs.nixlore.dev>
In-Reply-To: <111951.rc571455422@nixpkgs.nixlore.dev>
References: <111951@nixpkgs.nixlore.dev> <111951.rc571455422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111951#discussion_r573373509
X-GitHub-Login: aanderse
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

What I mean is that you use `requireFile` to get the 500Mb file into the nix store. This means there are now 2 copies on the users computer. A copy in `/tmp` (or wherever they put it) and a copy under `/nix/store`.

... right?
