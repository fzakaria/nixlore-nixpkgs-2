From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netpbm: Fix cross platform build
Date: Fri, 04 Sep 2020 14:38:42 +0000
Message-ID: <97009.rc483656658@nixpkgs.nixlore.dev>
In-Reply-To: <97009.patch.47b128ce8da1@nixpkgs.nixlore.dev>
References: <97009@nixpkgs.nixlore.dev> <97009.patch.47b128ce8da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97009#discussion_r483656658
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/netpbm/default.nix b/pkgs/tools/graphics/netpbm/default.nix
> @@ -27,12 +28,37 @@ stdenv.mkDerivation {
> [...]
> +  ];
> +
>    postPatch = ''
>      # Install libnetpbm.so symlink to correct destination
>      substituteInPlace lib/Makefile \
>        --replace '/sharedlink' '/lib'
> +  '' + (stdenv.lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
> +      substituteInPlace buildtools/configure.pl \

We do not use `buildtools/configure.pl` since it only supports interactive mode.
