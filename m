From: "alaviss" <alaviss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: fix python module lookup for libnftables
Date: Wed, 04 Oct 2023 21:50:43 +0000
Message-ID: <257499.rc1346506612@nixpkgs.nixlore.dev>
In-Reply-To: <257499.rc1345663990@nixpkgs.nixlore.dev>
References: <257499@nixpkgs.nixlore.dev> <257499.rc1345663990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257499#discussion_r1346506612
X-GitHub-Login: alaviss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
> @@ -35,6 +35,13 @@ stdenv.mkDerivation rec {
>        python3.pkgs.setuptools
>      ];
>  
> +  patches = [ ./fix-py-libnftables.patch ];

I think it's better to have this unconditional to prevent bitrot.
