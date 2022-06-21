From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Tue, 21 Jun 2022 00:12:37 +0000
Message-ID: <178258.rc902060889@nixpkgs.nixlore.dev>
In-Reply-To: <178258.patch.d0745d7b3b17@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev> <178258.patch.d0745d7b3b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#discussion_r902060889
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poac/default.nix b/pkgs/development/tools/poac/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DCPM_USE_LOCAL_PACKAGES=ON"
> +    "-DBOOST_ASIO_DISABLE_STD_ALIGNED_ALLOC=1" # https://github.com/msys2/MINGW-packages/issues/9827#issuecomment-947985996
> +    "-DBoost_NO_BOOST_CMAKE=ON" # https://github.com/msys2/MINGW-packages/issues/5233#issuecomment-485244682
> +  ];
> +
> +  nativeBuildInputs = [ cmake git cacert llvmPackages_14.clang ];

Is clang used as the C compiler? 
If this is the case, you should not put it here, but "implicitly" at `stdenv`.

```suggestion
  nativeBuildInputs = [ cmake git cacert ];
```
