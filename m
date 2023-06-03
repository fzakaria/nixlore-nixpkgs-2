From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ipfire-location-database: init at 2023-06-03
Date: Sat, 03 Jun 2023 11:41:01 +0000
Message-ID: <235746.rc1215455754@nixpkgs.nixlore.dev>
In-Reply-To: <235746.rc1215453781@nixpkgs.nixlore.dev>
References: <235746@nixpkgs.nixlore.dev> <235746.rc1215453781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235746#discussion_r1215455754
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/ipfire-geoip/default.nix b/pkgs/data/misc/ipfire-geoip/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [ python3 mmdbctl ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    python3 ${./csv-convertor.py} ${tor.geoip}/share/tor/geoip geoip.csv

We can download it from https://github.com/torproject/tor/tree/main/src/config. If we download the original database we need to package https://github.com/torproject/tor/tree/main/scripts/maint/geoip and location to convert it from .db to .txt to the Tor csv.
