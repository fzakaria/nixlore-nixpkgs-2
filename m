From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armv6 fixes
Date: Thu, 29 Sep 2022 20:12:28 +0000
Message-ID: <193492.rc983979882@nixpkgs.nixlore.dev>
In-Reply-To: <193492.rc983966415@nixpkgs.nixlore.dev>
References: <193492@nixpkgs.nixlore.dev> <193492.rc983966415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193492#discussion_r983979882
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14259,6 +14259,7 @@ with pkgs;
>        /**/ if platform.isDarwin then 11
>        else if platform.isFreeBSD then 7
>        else if platform.isAndroid then 12
> +      else if platform.isAarch32 then 7

Just try building `pkgsCross.raspberryPi.llvmPackages.compiler-rt-libc`.
It fails with some errors related to instructions not being available in thumb mode.

I don't know what the armv7 equivalent be, `pkgsCross.armv7l-hf-multiplatform`?
