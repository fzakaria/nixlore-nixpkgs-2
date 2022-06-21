From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Tue, 21 Jun 2022 00:23:15 +0000
Message-ID: <178258.rc902063657@nixpkgs.nixlore.dev>
In-Reply-To: <178258.patch.d0745d7b3b17@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev> <178258.patch.d0745d7b3b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#discussion_r902063657
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poac/default.nix b/pkgs/development/tools/poac/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "sha256-mrEtLyVnv6jggQICie210TZiG20eAacbjVXFlZqleVE=";
> +  };
> +
> +  cmakeFlags = [
> +    "-DCPM_USE_LOCAL_PACKAGES=ON"
> +    "-DBOOST_ASIO_DISABLE_STD_ALIGNED_ALLOC=1" # https://github.com/msys2/MINGW-packages/issues/9827#issuecomment-947985996
> +    "-DBoost_NO_BOOST_CMAKE=ON" # https://github.com/msys2/MINGW-packages/issues/5233#issuecomment-485244682
> +  ];

Put the comments before the options. It makes the expression more readable:

```suggestion
  cmakeFlags = [
    "-DCPM_USE_LOCAL_PACKAGES=ON"
    # https://github.com/msys2/MINGW-packages/issues/9827#issuecomment-947985996
    "-DBOOST_ASIO_DISABLE_STD_ALIGNED_ALLOC=1" 
    # https://github.com/msys2/MINGW-packages/issues/5233#issuecomment-485244682
    "-DBoost_NO_BOOST_CMAKE=ON" 
  ];
```
