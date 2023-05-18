From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysam: 0.20.0 -> 0.21.0
Date: Thu, 18 May 2023 13:33:40 +0000
Message-ID: <232583.rc1197836999@nixpkgs.nixlore.dev>
In-Reply-To: <232583.patch.880ef65c441e@nixpkgs.nixlore.dev>
References: <232583@nixpkgs.nixlore.dev> <232583.patch.880ef65c441e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232583#discussion_r1197836999
X-GitHub-Login: fabaff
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

Looks like that `cython` should go into `nativeBuildInputs` as it's not a runtime requirement.
