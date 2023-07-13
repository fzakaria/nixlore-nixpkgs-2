From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trust-dns: init
Date: Thu, 13 Jul 2023 11:01:49 +0000
Message-ID: <243244.rc1262396430@nixpkgs.nixlore.dev>
In-Reply-To: <243244.patch.64645a696a48@nixpkgs.nixlore.dev>
References: <243244@nixpkgs.nixlore.dev> <243244.patch.64645a696a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243244#discussion_r1262396430
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/trust-dns.nix b/nixos/modules/services/networking/trust-dns.nix
> @@ -0,0 +1,175 @@
> [...]
> +            };
> +            directory = mkOption {
> +              type = types.nullOr types.str;
> +              default = null;
> +              description = mdDoc ''
> +                The directory in which trust-dns should look for .zone files,
> +                whenever zones aren't specified by absolute path.
> +                If omitted, trust-dns looks for zone files in `/var/named`.

the binary name is `named` right ?
here it's the first time this appears in the docs. How about keeping everything under `/var/trust-dns` ? 
Then you just need to have `stateDirectory` variable.
