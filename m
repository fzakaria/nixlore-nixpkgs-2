From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/binfmt: Add support for using statically-linked QEMU
Date: Sat, 27 May 2023 17:44:41 +0000
Message-ID: <160802.rc1208078041@nixpkgs.nixlore.dev>
In-Reply-To: <160802.rc1208074707@nixpkgs.nixlore.dev>
References: <160802@nixpkgs.nixlore.dev> <160802.rc1208074707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160802#discussion_r1208078041
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -178,7 +186,12 @@ stdenv.mkDerivation rec {
> [...]
>      ++ lib.optional canokeySupport "--enable-canokey"
> -    ++ lib.optional capstoneSupport "--enable-capstone";
> +    ++ lib.optional capstoneSupport "--enable-capstone"
> +    ++ lib.optional (!pluginsSupport) "--disable-plugins"
> +    ++ lib.optional (!enableBlobs) "--disable-install-blobs"
> +
> +    # FIXME: "multiple definition of `strtoll'" with libnbcompat
> +    ++ lib.optional stdenv.hostPlatform.isStatic "--static --extra-ldflags=-Wl,--allow-multiple-definition";

Seems to be a conflict between libnbcompat and musl:

```
/nix/store/kbhvb5y763zm2xskz94j176qv2dvbv58-x86_64-unknown-linux-musl-binutils-2.40/bin/x86_64-unknown-linux-musl-ld: /nix/store/g29g3hydcrrjkisrmk96gnx23mnnldrj-musl-static-x86_64-unknown-linux-musl-1.2.3/li
b/libc.a(strtol.lo): in function `strtoll.localalias':                                                  
(.text.strtoll+0x0): multiple definition of `strtoll'; /nix/store/dp31apbsw47a9bm37w45kh96vkngh2az-compat-netbsd-static-x86_64-unknown-linux-musl-9.2/lib/libnbcompat.a(strtoll.o):(.text+0x0): first defined he
re
```

Also it appears that there are many more build dependencies that we can remove. I'll play around and see how much further we can reduce the input closure.
