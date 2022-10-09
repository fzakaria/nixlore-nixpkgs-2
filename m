From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs.meta.platforms: restrict to upstream-supported $TARGET_CPUs
Date: Sun, 09 Oct 2022 22:28:37 +0000
Message-ID: <194148.rc990849300@nixpkgs.nixlore.dev>
In-Reply-To: <194148.rc987717125@nixpkgs.nixlore.dev>
References: <194148@nixpkgs.nixlore.dev> <194148.rc987717125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194148#discussion_r990849300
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

> Did the previous version definitely work?

Yes.

I assume "previous version" means 69c266e4fb730dee38923fcea7012c0743f2a2ec.

> I don't see how it would since the check is implemented by just checking if a system double is in the platforms list.

> If it _did_ work, I guess it's fine, although I'd like to understand how.

Since #37395 you can now pass an attrset to `meta.platformMatch` and it does a structural match on it.  `meta.availableOn` uses that codepath.

It looks like `check-meta.nix` was not updated, so I have opened https://github.com/NixOS/nixpkgs/pull/195294

OfBorg CI passed because the `badPlatforms` check is looking for *mis*matches, so it "fails open" on unexpected input like wrong-type or misspelled platform strings (another reason to move away from them...)
