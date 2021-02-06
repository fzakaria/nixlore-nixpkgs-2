From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/quake3-server: Init
Date: Sat, 06 Feb 2021 16:33:53 +0000
Message-ID: <111951.rc571455422@nixpkgs.nixlore.dev>
In-Reply-To: <111951.patch.064b446fc0c7@nixpkgs.nixlore.dev>
References: <111951@nixpkgs.nixlore.dev> <111951.patch.064b446fc0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111951#discussion_r571455422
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

I'm thinking aloud here... maybe a good idea, maybe a bad idea...

How large is this file/are these files? If they are large this means the user has to duplicate them? Maybe we should change the `type` to `either package path` and allow the sysadmin to directly pass files into the program, or a store path.

Is that a good idea?
