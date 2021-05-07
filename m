From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiomysql: fix dependency on PyMySQL
Date: Fri, 07 May 2021 23:29:19 +0000
Message-ID: <122126.rc628609997@nixpkgs.nixlore.dev>
In-Reply-To: <122126.rc628599792@nixpkgs.nixlore.dev>
References: <122126@nixpkgs.nixlore.dev> <122126.rc628599792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122126#discussion_r628609997
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiomysql/default.nix b/pkgs/development/python-modules/aiomysql/default.nix
> @@ -18,6 +19,13 @@ buildPythonPackage rec {
>      sha256 = "1qvy3phbsxp55161dnppjfx2m1kn82v0irc3xzqw0adfd81vaiad";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/aio-libs/aiomysql/commit/919b997a9de7f53d721af76762fba425e306531e.patch";

~Is there a pull request that this commit is part of?~

Yes, changing it to `https://github.com/aio-libs/aiomysql/pull/554/commits/919b997a9de7f53d721af76762fba425e306531e.patch` would also be more clear.
