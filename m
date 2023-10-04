From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: fix python module lookup for libnftables
Date: Wed, 04 Oct 2023 11:48:03 +0000
Message-ID: <257499.rc1345663990@nixpkgs.nixlore.dev>
In-Reply-To: <257499.patch.c7c8da035d8c@nixpkgs.nixlore.dev>
References: <257499@nixpkgs.nixlore.dev> <257499.patch.c7c8da035d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257499#discussion_r1345663990
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
> @@ -35,6 +35,13 @@ stdenv.mkDerivation rec {
>        python3.pkgs.setuptools
>      ];
>  
> +  patches = [ ./fix-py-libnftables.patch ];

this could be 0 rebuilds if we only apply this, when `withPython` is `true`. not sure if that's worth the effort. in general it makes sense to have these patches unconditional, since they bitrot less easily that way.
