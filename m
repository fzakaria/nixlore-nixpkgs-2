From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Mon, 25 Oct 2021 08:57:53 +0000
Message-ID: <142758.rc735394796@nixpkgs.nixlore.dev>
In-Reply-To: <142758.rc735176238@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.rc735176238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r735394796
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/heisenbridge.nix b/nixos/modules/services/misc/heisenbridge.nix
> @@ -0,0 +1,185 @@
> [...]
> +                PrivateMounts = true;
> +                SystemCallFilter = "~@aio @clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @raw-io @setuid @swap";
> +                SystemCallArchitectures = "native";
> +                RestrictAddressFamilies = "AF_INET AF_INET6";
> +            };
> +        };
> +
> +        users.groups.heisenbridge = {};

That would indeed be preferable. The appservice-irc couldn't set this option for some reason I forgot and I didn't change that part of the code. IIRC something with the permsisions on the shared registration file? I'll investigate if I can re-add this.
