From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Fri, 02 Apr 2021 01:27:28 +0000
Message-ID: <118269.rc606027505@nixpkgs.nixlore.dev>
In-Reply-To: <118269.rc605880782@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.rc605880782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r606027505
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/cryfs/default.nix b/pkgs/tools/filesystems/cryfs/default.nix
> @@ -25,7 +25,8 @@ stdenv.mkDerivation rec {
>        url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/sys-fs/cryfs/files/cryfs-0.10.2-unbundle-libs.patch?id=192ac7421ddd4093125f4997898fb62e8a140a44";
>        sha256 = "0hzss5rawcjrh8iqzc40w5yjhxdqya4gbg6dzap70180s50mahzs";
>      })
> -  ];
> +  ] # Backported from https://github.com/cryfs/cryfs/pull/378
> +    ++ lib.optional stdenv.isDarwin ./use-macfuse.patch;

The patch from the linked PR only applies against the `develop` branch, so it had to be backported for the current release.
