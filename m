From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kde/frameworks: 5.93 -> 5.94
Date: Sat, 21 May 2022 00:40:32 +0000
Message-ID: <173266.rc878609683@nixpkgs.nixlore.dev>
In-Reply-To: <173266.rc878084702@nixpkgs.nixlore.dev>
References: <173266@nixpkgs.nixlore.dev> <173266.rc878084702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173266#discussion_r878609683
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kapidox.nix b/pkgs/development/libraries/kde-frameworks/kapidox.nix
> @@ -1,9 +1,25 @@
> -{ mkDerivation, lib, extra-cmake-modules, python3 }:
> +{ mkDerivation, python3, qtbase }:
>  
>  mkDerivation {

Is the trouble worth it? Not like we build several python libraries/applications for all supported python environments/versions, the build is just a couple of `setup.py` commands, only enough to satisfy this marginally required dependency. Also, I tried it a little, and my Nix knowledge may not be enough, as it may involve passing the whole attrset of pythonPackages as parameters of the derivation, as is done with the `libsForQt5` set, but I'm not sure about the safe way to do this with both in the same call.
