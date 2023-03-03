From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Fri, 03 Mar 2023 09:20:04 +0000
Message-ID: <218265.rc1124205313@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1123974782@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1123974782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1124205313
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -8,10 +8,11 @@
>  { blas
>  , cmake
>  , cudaPackages
> -, cudaSupport ? true
> +, cudaSupport ? true # Note: this way ofborg won't evaluate magma -> won't fail

It sets license to unfree. I assume it doesn't evaluate it, because I don't see ofborg complaining `NixOS/nixpkgs/master#magma` which is currently failing to evaluate
