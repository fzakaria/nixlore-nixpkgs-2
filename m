From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/binfmt: Add support for using statically-linked QEMU
Date: Sat, 27 May 2023 18:44:26 +0000
Message-ID: <160802.rc1208100695@nixpkgs.nixlore.dev>
In-Reply-To: <160802.rc1208074707@nixpkgs.nixlore.dev>
References: <160802@nixpkgs.nixlore.dev> <160802.rc1208074707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160802#discussion_r1208100695
X-GitHub-Login: alyssais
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

Thanks.  I wonder why we don't see this on other packages.  I'd like to take a look, but don't know when I'll have the capacity…
