From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcbor: 0.10.0 -> unstable-2023-01-29
Date: Mon, 30 Jan 2023 20:44:43 +0000
Message-ID: <213267.rc1091126919@nixpkgs.nixlore.dev>
In-Reply-To: <213267.patch.06667ffdc8d6@nixpkgs.nixlore.dev>
References: <213267@nixpkgs.nixlore.dev> <213267.patch.06667ffdc8d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213267#discussion_r1091126919
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcbor/default.nix b/pkgs/development/libraries/libcbor/default.nix
> @@ -13,28 +13,28 @@
> [...]
> -  ] ++ lib.optional finalAttrs.doCheck "-DWITH_TESTS=ON";
> -
> -  # 2 tests are not 32-bit clean: overflow size_t:
> -  #   https://github.com/PJK/libcbor/issues/263
> -  doCheck =
> -    !stdenv.hostPlatform.is32bit
> -    && (!stdenv.hostPlatform.isStatic)
> +    "-DCMAKE_BUILD_TYPE=Release"

Isn't `-DCMAKE_BUILD_TYPE=Release` already a setup hook default?  `pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_BUILD_TYPE=${cmakeBuildType:-Release} $cmakeFlags"`.
