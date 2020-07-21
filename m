From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Redox OS as a target
Date: Tue, 21 Jul 2020 01:28:19 +0000
Message-ID: <93568.rc457782089@nixpkgs.nixlore.dev>
In-Reply-To: <93568.rc457781022@nixpkgs.nixlore.dev>
References: <93568@nixpkgs.nixlore.dev> <93568.rc457781022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93568#discussion_r457782089
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/6/default.nix b/pkgs/development/compilers/gcc/6/default.nix
> @@ -64,9 +64,9 @@ let majorVersion = "6";
>  
>      inherit (stdenv) buildPlatform hostPlatform targetPlatform;
>  
> -    patches =
> -      [ ../use-source-date-epoch.patch ./0001-Fix-build-for-glibc-2.31.patch ]
> -      ++ optional (targetPlatform != hostPlatform) ../libstdc++-target.patch
> +    patches = (if stdenv.targetPlatform.isRedox then [] else

Fixed by https://github.com/NixOS/nixpkgs/pull/93568/commits/d9557609c12ff38b9dd4426d6e84d8c2435fdd0f
