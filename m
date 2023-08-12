From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: unstable-2023-01-17 -> unstable-2024-03-16
Date: Sat, 12 Aug 2023 08:20:32 +0000
Message-ID: <248456.rc1292154154@nixpkgs.nixlore.dev>
In-Reply-To: <248456.patch.4719f5d0f474@nixpkgs.nixlore.dev>
References: <248456@nixpkgs.nixlore.dev> <248456.patch.4719f5d0f474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248456#discussion_r1292154154
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -1,71 +1,117 @@
> [...]
> +    echo -n ${ucd_version} > Caches/UCD/version.txt
> +    echo -n ${tzdb_version} > Caches/TZDB/version.txt
> +    echo -n ${cacert_version} > Caches/CACERT/version.txt
> +
> +    chmod -w Caches/UCD
> +    chmod -w Caches/CLDR
> +    chmod -w Caches/TZDB
> +    chmod -w Caches/CACERT

This can be done with [`postFetch`](https://github.com/NixOS/nixpkgs/blob/5522989d34c2d689b79716964cb1b343b87f2bfe/pkgs/build-support/fetchzip/default.nix#L15) in `fetchzip` (unless we end up doing separate packages as was suggested in the other thread)
