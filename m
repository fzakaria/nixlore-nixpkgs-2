From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiomysql: fix dependency on PyMySQL
Date: Fri, 07 May 2021 23:23:13 +0000
Message-ID: <122126.rc628607210@nixpkgs.nixlore.dev>
In-Reply-To: <122126.rc628599792@nixpkgs.nixlore.dev>
References: <122126@nixpkgs.nixlore.dev> <122126.rc628599792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122126#discussion_r628607210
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

My impression is that there's some concern from a security perspective about patches that _appear_ as if they're from one repository, but are actually from a fork: https://github.com/NixOS/nixpkgs/issues/20836#issuecomment-626566603. In this case, there's no security issue, but in the future, nixpkgs-hammering might flag this as a possible issue: https://github.com/jtojnar/nixpkgs-hammering/pull/96
