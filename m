From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs.meta.platforms: restrict to upstream-supported $TARGET_CPUs
Date: Mon, 15 May 2023 08:15:01 +0000
Message-ID: <194148.rc1193488867@nixpkgs.nixlore.dev>
In-Reply-To: <194148.rc1193469171@nixpkgs.nixlore.dev>
References: <194148@nixpkgs.nixlore.dev> <194148.rc1193469171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194148#discussion_r1193488867
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -212,7 +212,18 @@ stdenv'.mkDerivation {
> [...]
> +    # `boot.zfs.enabled` property is `readOnly`, excluding platforms where ZFS
> +    # does not build is the only way to produce a NixOS installer on such
> +    # platforms.
> +    # https://github.com/openzfs/zfs/blob/6a6bd493988c75331deab06e5352a9bed035a87d/config/always-arch.m4#L16
> +    platforms =
> +      with lib.systems.inspect.patterns;
> +      map (p: p // isLinux) [ isx86_32 isx86_64 isPower isAarch64 isSparc ];
> +    badPlatforms = with lib.systems.inspect.patterns; [ isMips64 ];

I've dropped the `badPlatforms` attribute.
