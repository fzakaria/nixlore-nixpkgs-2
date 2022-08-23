From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portableService: tooling to create portable service images
Date: Tue, 23 Aug 2022 18:34:47 +0000
Message-ID: <161278.rc952985555@nixpkgs.nixlore.dev>
In-Reply-To: <161278.rc952973164@nixpkgs.nixlore.dev>
References: <161278@nixpkgs.nixlore.dev> <161278.rc952973164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161278#discussion_r952985555
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/portable-service/default.nix b/pkgs/build-support/portable-service/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +    mkdir -p nix/store
> +    for i in $(< $closureInfo/store-paths); do
> +      cp -a "$i" "''${i:1}"
> +    done
> +
> +    mksquashfs nix ${rootfs}/* $out \
> +      -quiet -noappend \

mksquashfs is unnecessary verbose by default. this quiets it down. it shouldn't hide errors.

alas, good point, I might need to add `-exit-on-error` just in case (by default it skips files that it can't add to the archive).
