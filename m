From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] influxdb2: 2.0.8 -> 2.1.1
Date: Thu, 16 Dec 2021 20:15:12 +0000
Message-ID: <147679.rc770891314@nixpkgs.nixlore.dev>
In-Reply-To: <147679.rc770884039@nixpkgs.nixlore.dev>
References: <147679@nixpkgs.nixlore.dev> <147679.rc770884039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147679#discussion_r770891314
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21332,7 +21332,13 @@ with pkgs;
> [...]
> -  influxdb2 = callPackage ../servers/nosql/influxdb2 { };
> +  influxdb2-server = callPackage ../servers/nosql/influxdb2 {
> +    buildGoModule = buildGo117Module;
> +  };
> +  influxdb2-cli = callPackage ../servers/nosql/influxdb2/cli.nix {
> +    buildGoModule = buildGo117Module;
> +  };
> +  influxdb2 = callPackage ../servers/nosql/influxdb2/combined.nix { };

Both done. I also added the package split as a "notable change" in the 22.05 release notes.
