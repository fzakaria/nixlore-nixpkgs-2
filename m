From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs.meta.platforms: restrict to upstream-supported $TARGET_CPUs
Date: Wed, 05 Oct 2022 09:25:36 +0000
Message-ID: <194148.rc987717125@nixpkgs.nixlore.dev>
In-Reply-To: <194148.r1131139191@nixpkgs.nixlore.dev>
References: <194148@nixpkgs.nixlore.dev> <194148.r1131139191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194148#discussion_r987717125
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -202,7 +202,21 @@ let
> [...]
> +        # It is important that `meta.availableOn` fails for platforms where zfs
> +        # does not build, because this is the only way to produce a NixOS
> +        # installer on those platforms (the `boot.zfs.enabled` property is
> +        # `readOnly`).
> +        #
> +        platforms =
> +          with lib.systems.inspect.patterns;
> +          map (p: p // isLinux) [ isx86_32 isx86_64 isPower isAarch64 isSparc ];

This is a bit complicated.  There aren't that many supported doubles, so couldn't we just list them?
