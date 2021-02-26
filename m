From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost: fix cross-compile support
Date: Fri, 26 Feb 2021 05:30:57 +0000
Message-ID: <114411.rc583393434@nixpkgs.nixlore.dev>
In-Reply-To: <114411.rc583235601@nixpkgs.nixlore.dev>
References: <114411@nixpkgs.nixlore.dev> <114411.rc583235601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114411#discussion_r583393434
X-GitHub-Login: oxalica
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

@r-burns 
It leads to 10538 packages updates. Maybe we should merge this to `staging`? I'm not sure how to change "target branch" for an opened PR.
