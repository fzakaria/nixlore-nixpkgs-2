From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Fri, 25 Aug 2023 08:33:57 +0000
Message-ID: <225904.rc1305366482@nixpkgs.nixlore.dev>
In-Reply-To: <225904.patch.27a935d0710a@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev> <225904.patch.27a935d0710a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#discussion_r1305366482
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xtensor/default.nix b/pkgs/development/libraries/xtensor/default.nix
> @@ -2,36 +2,38 @@
> [...]
>    nativeBuildInputs = [ cmake ];
>    propagatedBuildInputs = [ xtl xsimd ];
>  
>    cmakeFlags = [ "-DBUILD_TESTS=ON" ];
>  
>    doCheck = true;
> -  nativeCheckInputs = [ gtest ];
> +  checkInputs = [

I think `checkInputs` is discouraged mostly, ever since https://github.com/NixOS/nixpkgs/pull/206742/commits/f39abbc3500451fc00c80fed71b0f6f7bba8b6a4 . Use `nativeCheckInputs`, when cross compiling, testing doesn't make sense usually.
