From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost: fix cross-compile support
Date: Fri, 26 Feb 2021 05:57:46 +0000
Message-ID: <114411.rc583401243@nixpkgs.nixlore.dev>
In-Reply-To: <114411.rc583235601@nixpkgs.nixlore.dev>
References: <114411@nixpkgs.nixlore.dev> <114411.rc583235601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114411#discussion_r583401243
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -124,15 +124,20 @@ stdenv.mkDerivation {
>      extraPrefix = "libs/context/";
>    })
>    ++ optional (and (versionAtLeast version "1.70") (!versionAtLeast version "1.73")) ./cmake-paths.patch
> -  ++ optional (versionAtLeast version "1.73") ./cmake-paths-173.patch;
> +  ++ optional (versionAtLeast version "1.73") ./cmake-paths-173.patch
> +  ++ optional (stdenv.hostPlatform != stdenv.buildPlatform) (

Yep staging for sure. If you hit the 'edit' button up top it'll let you change the target branch.
