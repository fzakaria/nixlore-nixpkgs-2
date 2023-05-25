From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/binfmt: Add support for using statically-linked QEMU
Date: Thu, 25 May 2023 16:29:41 +0000
Message-ID: <160802.rc1205763226@nixpkgs.nixlore.dev>
In-Reply-To: <160802.patch.ca5b9dc54a99@nixpkgs.nixlore.dev>
References: <160802@nixpkgs.nixlore.dev> <160802.patch.ca5b9dc54a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160802#discussion_r1205763226
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -111,8 +117,14 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://salsa.debian.org/qemu-team/qemu/-/raw/master/debian/patches/linux-user-binfmt-P.diff";
> +      sha256 = "sha256-oWMF0hbpzskus/1Ga4n1n868qx7PbY6nNjVHLZoOMeA=";
> +    })
>    ]
> -  ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch;
> +  ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch
> +  ++ lib.optional stdenv.hostPlatform.isStatic ./aio-find-static-library.patch;

What would it take for this to be upstreamable?
