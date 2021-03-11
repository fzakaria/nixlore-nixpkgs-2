From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] treewide (darwin): fix or enable darwin build for many packages (5)
Date: Thu, 11 Mar 2021 20:03:04 +0000
Message-ID: <115974.rc592683400@nixpkgs.nixlore.dev>
In-Reply-To: <115974.patch.076c9dbef27c@nixpkgs.nixlore.dev>
References: <115974@nixpkgs.nixlore.dev> <115974.patch.076c9dbef27c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115974#discussion_r592683400
X-GitHub-Login: r-burns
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

Alternatively, as of v131.1.0 these aren't hardcoded.

https://github.com/mborgerding/kissfft/commit/fcf9fa9a47c4c0fec252bbb3951ce044ca8dc129
