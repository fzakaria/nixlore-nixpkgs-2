From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sanoid: add `frequently` option
Date: Tue, 20 Jul 2021 01:27:18 +0000
Message-ID: <130082.rc672741806@nixpkgs.nixlore.dev>
In-Reply-To: <130082.patch.891f0296874d@nixpkgs.nixlore.dev>
References: <130082@nixpkgs.nixlore.dev> <130082.patch.891f0296874d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130082#discussion_r672741806
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -10,7 +10,23 @@ let
> [...]
> +      description = ''
> +        Interval for frequent snapshots. Remember to also change <option>services.sanoid.interval</option> if needed.
> +        See <link xlink:href="https://github.com/jimsalterjrs/sanoid/blob/master/sanoid.defaults.conf"/> for examples.
> +      '';
> +      type = with types; nullOr ints.unsigned;
> +      default = null;
> +    };
> +    frequentPeriod = frequent_period;

This is not necessary; the other aliases are only included for backward compatibility.
