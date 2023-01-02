From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: Implement cmdline-tools and patcher
Date: Mon, 02 Jan 2023 21:10:07 +0000
Message-ID: <208793.rc1060189400@nixpkgs.nixlore.dev>
In-Reply-To: <208793.patch.9c4e43ab70c5@nixpkgs.nixlore.dev>
References: <208793@nixpkgs.nixlore.dev> <208793.patch.9c4e43ab70c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208793#discussion_r1060189400
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
> @@ -2,7 +2,7 @@
>  , licenseAccepted ? false
>  }:
>  
> -{ toolsVersion ? "26.1.1"
> +{ cmdLineToolsVersion ? "8.0"
>  , platformToolsVersion ? "33.0.3"
>  , buildToolsVersions ? [ "33.0.1" ]
>  , includeEmulator ? false

Can we still include a `toolsVersion ? null` after cmdLineToolsVersion and assert that it remains null? (And tell people to either remove it or switch to `cmdLinetoolsVersion` if it's provided?)
