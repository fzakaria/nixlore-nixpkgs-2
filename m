From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/inspect.nix: replace isPowerPC with isPower32BigEndian
Date: Fri, 29 Apr 2022 09:28:12 +0000
Message-ID: <168113.rc861640516@nixpkgs.nixlore.dev>
In-Reply-To: <168113.patch.c0085404bd9d@nixpkgs.nixlore.dev>
References: <168113@nixpkgs.nixlore.dev> <168113.patch.c0085404bd9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168113#discussion_r861640516
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -481,7 +481,7 @@ in
>                  + lib.optionalString (isx86_32 || isx86_64) "-Xbcj x86"
>                  # Untested but should also reduce size for these platforms
>                  + lib.optionalString (isAarch32 || isAarch64) "-Xbcj arm"
> -                + lib.optionalString (isPowerPC) "-Xbcj powerpc"
> +                + lib.optionalString (isPower32BigEndian) "-Xbcj powerpc"

I checked and the `xz` man page says it supports

```
PowerPC         4       Big endian only
```

While it doesn't explicitly say 64bit is not supported, it seems that way. So this seems correct after all!
