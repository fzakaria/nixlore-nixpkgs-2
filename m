From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.50.0 -> 0.51.2
Date: Tue, 20 Sep 2022 09:06:51 +0000
Message-ID: <191958.rc975086504@nixpkgs.nixlore.dev>
In-Reply-To: <191958.rc974704950@nixpkgs.nixlore.dev>
References: <191958@nixpkgs.nixlore.dev> <191958.rc974704950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191958#discussion_r975086504
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -32,8 +32,8 @@ stdenv.mkDerivation (rec {
>        googletest = fetchFromGitHub {
>          owner = "google";
>          repo = "googletest";
> -        rev = "release-1.10.0";
> -        sha256 = "1zbmab9295scgg4z2vclgfgjchfjailjnvzc6f5x9jvlsdi3dpwz";
> +        rev = "release-1.11.0";

> diverge from the versions used by every other distribution build.

At Nix, the philosophy is always use latest as long as is not breaking software.
Notice: Duplicating versions makes general upgrade harder, duplicates builds, etc.
Ideally we should avoid specific versions and prefer a general package whenever possible.
`googletest` package is not generally packaged at nixpkgs yet, and it is just being duplicated at specific version.
What I am trying to figure out is if `googletest` downstream packages really require a specific version or would a general version would work for all/most.

In case of a specific version, there is two requirements:
* Comment the source of version at project -> file -> line. (Mandatory)
* Customized update script (to enable bot upgrades). (Desirable)
