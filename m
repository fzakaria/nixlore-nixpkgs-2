From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs.meta.platforms: restrict to upstream-supported $TARGET_CPUs
Date: Sun, 09 Oct 2022 17:41:44 +0000
Message-ID: <194148.rc990817610@nixpkgs.nixlore.dev>
In-Reply-To: <194148.rc987717125@nixpkgs.nixlore.dev>
References: <194148@nixpkgs.nixlore.dev> <194148.rc987717125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194148#discussion_r990817610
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

Hmm.  Did the previous version definitely work?  I don't see how it would since the check is implemented by just checking if a system double is in the platforms list.

https://github.com/NixOS/nixpkgs/blob/987d2f575aff1da36d964a6e3fd3e4ba42445a76/pkgs/stdenv/generic/check-meta.nix#L57-L59

If it _did_ work, I guess it's fine, although I'd like to understand how.  Otherwise, you could do something like this:

```nix
with platforms;
  intersectLists linux (x86 ++ power ++ arm ++ aarch64 ++ sparc);
```

Although I notice we're missing `lib.platforms.power` and `lib.platforms.sparc`, so you'd have to add those in lib/systems/doubles.nix.
