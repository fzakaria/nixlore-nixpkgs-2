From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Fri, 25 Aug 2023 08:32:57 +0000
Message-ID: <225904.rc1305364990@nixpkgs.nixlore.dev>
In-Reply-To: <225904.patch.27a935d0710a@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev> <225904.patch.27a935d0710a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#discussion_r1305364990
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xtensor/default.nix b/pkgs/development/libraries/xtensor/default.nix
> @@ -2,36 +2,38 @@
> [...]
> +    substituteInPlace xtensor.pc.in \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
> +  '';
> +
>    nativeBuildInputs = [ cmake ];
>    propagatedBuildInputs = [ xtl xsimd ];
>  
>    cmakeFlags = [ "-DBUILD_TESTS=ON" ];

```suggestion
  # Usually this cmakeFlag is `BUILD_TESTING`, and cmake's setup-hook 
  # performs a similar logic
  cmakeFlags = [
    `"-DBUILD_TESTS=${if stdenv.hostPlatform == stdenv.targetPlatform && doCheck then "ON" else "OFF"}"
  ];
```
