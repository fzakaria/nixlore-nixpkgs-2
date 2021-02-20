From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix cross-compile support
Date: Sat, 20 Feb 2021 02:14:01 +0000
Message-ID: <105478.rc579573821@nixpkgs.nixlore.dev>
In-Reply-To: <105478.rc579573484@nixpkgs.nixlore.dev>
References: <105478@nixpkgs.nixlore.dev> <105478.rc579573484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105478#discussion_r579573821
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -114,7 +114,8 @@ stdenv.mkDerivation {
>      then ./darwin-1.55-no-system-python.patch
>      else ./darwin-no-system-python.patch)
>    ++ optional (and (versionAtLeast version "1.70") (!versionAtLeast version "1.73")) ./cmake-paths.patch
> -  ++ optional (versionAtLeast version "1.73") ./cmake-paths-173.patch;
> +  ++ optional (versionAtLeast version "1.73") ./cmake-paths-173.patch
> +  ++ optional (stdenv.hostPlatform != stdenv.buildPlatform) ./cross.patch;

Can you post the correct patch, please?
Or push it here or open a new PR.
