From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/binfmt: Add support for using statically-linked QEMU
Date: Sat, 27 May 2023 05:19:04 +0000
Message-ID: <160802.rc1207684127@nixpkgs.nixlore.dev>
In-Reply-To: <160802.rc1205763226@nixpkgs.nixlore.dev>
References: <160802@nixpkgs.nixlore.dev> <160802.rc1205763226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160802#discussion_r1207684127
X-GitHub-Login: zhaofengli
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

This seems to be [already gone](https://github.com/qemu/qemu/blob/ac84b57b4d74606f7f83667a0606deef32b2049d/meson.build#L856) since https://github.com/qemu/qemu/commit/063d5119c18af76b9e3303856dd114b36a8e1a43 and should land in QEMU 8.1. I'll add a comment about this.
