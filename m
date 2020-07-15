From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Wed, 15 Jul 2020 11:46:08 +0000
Message-ID: <91121.rc454990382@nixpkgs.nixlore.dev>
In-Reply-To: <91121.rc454902084@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.rc454902084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r454990382
X-GitHub-Login: m1cr0man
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

Good idea! Wrt the minica unit's group, that's an oversight on my part. I will set it to acme.
