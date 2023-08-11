From: "ADKaster" <ADKaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: unstable-2023-01-17 -> unstable-2024-03-16
Date: Fri, 11 Aug 2023 15:08:58 +0000
Message-ID: <248456.rc1291457015@nixpkgs.nixlore.dev>
In-Reply-To: <248456.rc1291172612@nixpkgs.nixlore.dev>
References: <248456@nixpkgs.nixlore.dev> <248456.rc1291172612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248456#discussion_r1291457015
X-GitHub-Login: ADKaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -1,71 +1,117 @@
> [...]
> +    url = "https://data.iana.org/time-zones/releases/tzdata${tzdb_version}.tar.gz";
> +    stripRoot = false;
> +    hash = "sha256-G/IC0EHQcuXUTr2G/6Kn1giC0d1WC9hHIE2fQI26rlM=";
> +  };
> +  cacert = fetchurl {
> +    url = "https://curl.se/ca/cacert-${cacert_version}.pem";
> +    hash = "sha256-X63K6QqkrgQRUPji0mw32YBSLNtJ+SP8HhteuNdOca0=";
> +  };

hm ok. 

looks like we could use `unicode-character-database` for the UCD download, the versions match (atm). But, the build step would still need to have the `version.txt` file in the location of the database at build time, and not at runtime.

there's a `tzdata` package as well, but I'm not sure whether it actually installs the raw extracted files, or simply compiles them into a more distro-usable format.

The `cldr-annotations` package doesn't use the JSON download of the CLDR release, and seems to only grab the "common" files, whereas we use more than just those.

we can definitely use the cacert package though
