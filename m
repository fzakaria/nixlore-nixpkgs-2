From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 17:07:43 +0000
Message-ID: <124435.rc639938785@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc639841057@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc639841057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639938785
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,168 @@
> [...]
> +              type = types.listOf types.str;
> +              default = [ "matrix.org" ];
> +              description = "Servers trusted with signing server keys.";
> +            };
> +
> +            global.address = mkOption {
> +              type = types.str;
> +              default = "127.0.0.1";

Not to my knowledge. Usually people do something like `isIPv6 = ip: builtins.length (lib.splitString ":" ip) > 2;` (taken from the nat module). You could probably just use `lib.hasInfix ":" addr` to decide that..
