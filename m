From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] treewide (darwin): fix or enable darwin build for many packages (5)
Date: Fri, 12 Mar 2021 08:51:31 +0000
Message-ID: <115974.rc593005216@nixpkgs.nixlore.dev>
In-Reply-To: <115974.rc592683400@nixpkgs.nixlore.dev>
References: <115974@nixpkgs.nixlore.dev> <115974.rc592683400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115974#discussion_r593005216
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kissfft/default.nix b/pkgs/development/libraries/kissfft/default.nix
> @@ -30,6 +30,11 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace "gcc" "${stdenv.cc.targetPrefix}cc" \
> +      --replace "ar" "${stdenv.cc.targetPrefix}ar"

Can this be applied with fetchpatch?
