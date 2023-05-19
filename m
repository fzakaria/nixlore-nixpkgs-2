From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysam: 0.20.0 -> 0.21.0
Date: Fri, 19 May 2023 01:05:25 +0000
Message-ID: <232583.rc1198447401@nixpkgs.nixlore.dev>
In-Reply-To: <232583.rc1197836999@nixpkgs.nixlore.dev>
References: <232583@nixpkgs.nixlore.dev> <232583.rc1197836999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232583#discussion_r1198447401
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
> @@ -8,35 +8,36 @@
> [...]
>      curl
> -    cython
>      libdeflate
>      xz
>      zlib
>    ];
>  
> +  propagatedBuildInputs = [ cython ];

I agree that it is not runtime dependencies, but it seems that the libraries that depend on "pysam" (deeptools and truvari) require cython to be in the propagatedBuildInputs.
