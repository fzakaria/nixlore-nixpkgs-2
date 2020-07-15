From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Wed, 15 Jul 2020 09:01:35 +0000
Message-ID: <91121.rc454902084@nixpkgs.nixlore.dev>
In-Reply-To: <91121.patch.34b5c5c1a408@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.patch.34b5c5c1a408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r454902084
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -1,11 +1,296 @@
> [...]
>  let
> -
>    cfg = config.security.acme;
>  
> +  # Used to calculate timer accuracy for coalescing
> +  numCerts = length (builtins.attrNames cfg.certs);
> +  _24hSecs = 60 * 60 * 24;
> +

Can you add a comment here describing some basic conventions for all of these services?

They run as the acme user with their own private /tmp.
Except from the minica unit (why), they also run as the `acme` group.
Files from `/var/lib/acme` are bind-mounted into paths inside `/tmp` as-needed.
