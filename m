From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud26: init at 26.0.0beta1
Date: Sat, 28 Jan 2023 20:54:29 +0000
Message-ID: <212912.rc1089811007@nixpkgs.nixlore.dev>
In-Reply-To: <212912.patch.aefbc9623b78@nixpkgs.nixlore.dev>
References: <212912@nixpkgs.nixlore.dev> <212912.patch.aefbc9623b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212912#discussion_r1089811007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
> @@ -51,14 +52,19 @@ in {
> [...]
> -  # curl 'https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2.sha256'
> +  nextcloud26 = generic {
> +    version = "26.0.0beta1";
> +    hash = "sha256-EfSfn0KjQzciHa3VcrDhGC/aZUw/KDjihXs+qVIcYX0=";
> +  };
> +
> +  # tip: get hash with:
> +  # nix hash to-sri --type sha256 $(curl https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2.sha256 | cut -d' ' -f1)

Or just use TOFU...
