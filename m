From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "Lightweight Music Server" application + service
Date: Wed, 24 Nov 2021 13:30:24 +0000
Message-ID: <147206.rc756076883@nixpkgs.nixlore.dev>
In-Reply-To: <147206.patch.b8b238c1f646@nixpkgs.nixlore.dev>
References: <147206@nixpkgs.nixlore.dev> <147206.patch.b8b238c1f646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147206#discussion_r756076883
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/lms.nix b/nixos/modules/services/misc/lms.nix
> @@ -0,0 +1,234 @@
> [...]
> +
> +    coverArtJpegQuality = mkOption {
> +      type = types.int;
> +      default = 75;
> +      description = ''
> +        JPEG quality for covers (range is 1-100).
> +      '';
> +    };

According to NixOS best practices it would be better to create a single `settings` option than to include each of these options. If still desired the `settings` options could include a type hint in for each of the above values by utilizing `freeformType`.

See https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md for details, and please do not hesitate if you have any questions, or just need a hand hacking it together. I'm always happy to help.
