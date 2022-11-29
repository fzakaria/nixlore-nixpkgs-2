From: "sethmiller" <sethmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.prisma: 4.6.0 -> 4.6.1
Date: Tue, 29 Nov 2022 16:17:20 +0000
Message-ID: <201285.rc1034968415@nixpkgs.nixlore.dev>
In-Reply-To: <201285.rc1027179957@nixpkgs.nixlore.dev>
References: <201285@nixpkgs.nixlore.dev> <201285.rc1027179957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201285#discussion_r1034968415
X-GitHub-Login: sethmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -13,7 +13,7 @@
>  # function correctly.
>  rustPlatform.buildRustPackage rec {
>    pname = "prisma-engines";
> -  version = "4.6.0";
> +  version = "4.6.1";
>  
>    src = fetchFromGitHub {

@tomhoule When I tested your change locally, I still trigger the same `enum` bug that was fixed in 4.6.1. When I [updated the sha](https://github.com/sethmiller/nixpkgs/commit/32f1d6b441e302b75a90e787f54262c540ae8c66) and retested, I could no longer reproduce the issue. It was odd because `prisma version` reported `4.6.1` but it very much appears that `4.6.0` was being executed. I don't have a great understanding of the Nix internals, admittedly, but perhaps the sha is used for a cache look up but the cache results aren't validated against the other `fetchFromGithub` parameters. Or I just did something wrong when testing.
