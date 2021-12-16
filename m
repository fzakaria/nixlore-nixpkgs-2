From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] influxdb2: 2.0.8 -> 2.1.1
Date: Thu, 16 Dec 2021 20:02:27 +0000
Message-ID: <147679.rc770884039@nixpkgs.nixlore.dev>
In-Reply-To: <147679.patch.84bc3a02807f@nixpkgs.nixlore.dev>
References: <147679@nixpkgs.nixlore.dev> <147679.patch.84bc3a02807f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147679#discussion_r770884039
X-GitHub-Login: abbradar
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

Two small points:

* We should also use `influxdb2-server` in `influxdb2` NixOS module;
* Maybe add an explicit comment here stating that this is for backwards compatibility? I expect us to drop it in some release.
