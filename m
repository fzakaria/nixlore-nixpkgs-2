From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs.meta.platforms: restrict to upstream-supported $TARGET_CPUs
Date: Mon, 15 May 2023 07:58:53 +0000
Message-ID: <194148.rc1193469171@nixpkgs.nixlore.dev>
In-Reply-To: <194148.patch.53c8cd6af820@nixpkgs.nixlore.dev>
References: <194148@nixpkgs.nixlore.dev> <194148.patch.53c8cd6af820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194148#discussion_r1193469171
X-GitHub-Login: alyssais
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

Apologies if we went over this already and I forgot, but I looked through the discussion on this PR and didn't see it — Isn't this line redundant with the line above?
