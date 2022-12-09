From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: add cudaFlags
Date: Fri, 09 Dec 2022 20:17:20 +0000
Message-ID: <205351.rc1044813928@nixpkgs.nixlore.dev>
In-Reply-To: <205351.patch.0967da575d55@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev> <205351.patch.0967da575d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351#discussion_r1044813928
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
> @@ -2,11 +2,10 @@
>  , opencv3, gtest, blas, gomp, llvmPackages, perl
>  , cudaSupport ? config.cudaSupport or false, cudaPackages ? {}, nvidia_x11
>  , cudnnSupport ? cudaSupport
> -, cudaCapabilities ? [ "3.7" "5.0" "6.0" "7.0" "7.5" "8.0" "8.6" ]

This change removes user's ability to customize `cudaCapabilities` on a per-package basis. Standardizing `cudaCapabilities` across nixpkgs is a big step forward, but it cannot come at the cost of losing per-package customization.

What about something like
```nix
, cudaCapabilities ? cudaFlags.cudaCapabilities
```
instead?
