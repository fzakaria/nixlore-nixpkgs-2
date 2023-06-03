From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ipfire-location-database: init at 2023-06-03
Date: Sat, 03 Jun 2023 11:36:32 +0000
Message-ID: <235746.rc1215453781@nixpkgs.nixlore.dev>
In-Reply-To: <235746@nixpkgs.nixlore.dev>
References: <235746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235746#discussion_r1215453781
X-GitHub-Login: NickCao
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

Or shall we directly download the database from https://location.ipfire.org/databases/1/archive/
