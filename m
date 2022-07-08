From: "shanesveller" <shanesveller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gfold: 4.0.0 -> 4.0.1
Date: Fri, 08 Jul 2022 16:41:25 +0000
Message-ID: <180546.rc916982196@nixpkgs.nixlore.dev>
In-Reply-To: <180546.patch.a032fda79cfe@nixpkgs.nixlore.dev>
References: <180546@nixpkgs.nixlore.dev> <180546.patch.a032fda79cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180546#discussion_r916982196
X-GitHub-Login: shanesveller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gfold/default.nix b/pkgs/applications/version-management/git-and-tools/gfold/default.nix
> @@ -10,21 +10,18 @@
>  , testers
>  }:
>  
> -let
> +rustPlatform.buildRustPackage rec {

I was deliberate in avoiding recursive here when writing the derivation initially, as I consider it an anti-pattern and [I'm not alone](https://nix.dev/anti-patterns/language.html#rec-expression). I find infinite-recursion errors especially frustrating.
