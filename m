From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Redox OS as a target
Date: Tue, 21 Jul 2020 07:19:44 +0000
Message-ID: <93568.rc457887844@nixpkgs.nixlore.dev>
In-Reply-To: <93568.patch.60fd049b6552@nixpkgs.nixlore.dev>
References: <93568@nixpkgs.nixlore.dev> <93568.patch.60fd049b6552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93568#discussion_r457887844
X-GitHub-Login: flokli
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
> +    patches = optionals (!stdenv.targetPlatform.isRedox) [
> +      ../use-source-date-epoch.patch ./0001-Fix-build-for-glibc-2.31.patch

Do these patches not apply cleanly on the redox gcc fork, or are already applied there?

We usually try to apply patches unconditionally of the platform.
