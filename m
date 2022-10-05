From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs.meta.platforms: restrict to upstream-supported $TARGET_CPUs
Date: Wed, 05 Oct 2022 10:35:49 +0000
Message-ID: <194148.rc987775892@nixpkgs.nixlore.dev>
In-Reply-To: <194148.rc987717125@nixpkgs.nixlore.dev>
References: <194148@nixpkgs.nixlore.dev> <194148.rc987717125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194148#discussion_r987775892
X-GitHub-Login: ghost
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

IMHO platform doubles are sort of a crude last resort, like colon-separated $PATH strings instead of a list of strings, but maybe that's just my personal taste.

Once you expand out all the 32-bit/64-bit and endianness possibilities the list gets longer since the ZFS configury uses shell globbing for this.  Latest push c5138fd1faeb does this.  If you like it it's okay with me; if not let me know and I will roll it back.
