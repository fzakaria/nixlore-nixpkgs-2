From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: add targetPrefix to hardcoded references to CC=cc
Date: Wed, 17 Feb 2021 00:13:40 +0000
Message-ID: <113295.rc577228420@nixpkgs.nixlore.dev>
In-Reply-To: <113295.patch.223f25cf4a2c@nixpkgs.nixlore.dev>
References: <113295@nixpkgs.nixlore.dev> <113295.patch.223f25cf4a2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113295#discussion_r577228420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/unar/default.nix b/pkgs/tools/archivers/unar/default.nix
> @@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      for f in Makefile.linux ../UniversalDetector/Makefile.linux ; do
>        substituteInPlace $f \
> -        --replace "= gcc" "=cc" \
> +        --replace "= gcc" "=${stdenv.cc.targetPrefix}cc" \
>          --replace "= g++" "=c++" \

```suggestion
        --replace "= g++" "=c++" \
```
```suggestion
        --replace "= g++" "=${stdenv.cc.targetPrefix}c++" \
```
