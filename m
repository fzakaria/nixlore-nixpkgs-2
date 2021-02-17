From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: add targetPrefix to hardcoded references to CC=cc
Date: Wed, 17 Feb 2021 00:12:06 +0000
Message-ID: <113295.rc577227868@nixpkgs.nixlore.dev>
In-Reply-To: <113295.patch.223f25cf4a2c@nixpkgs.nixlore.dev>
References: <113295@nixpkgs.nixlore.dev> <113295.patch.223f25cf4a2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113295#discussion_r577227868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/tzdata/default.nix b/pkgs/data/misc/tzdata/default.nix
> @@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
>    preInstall = ''
>       mv zic.o zic.o.orig
>       mv zic zic.orig
> -     make $makeFlags cc=cc AR=ar zic
> +     make $makeFlags cc=${stdenv.cc.targetPrefix}cc AR=ar zic

```suggestion
     make $makeFlags cc=${stdenv.cc.targetPrefix}cc AR=${stdenv.cc.targetPrefix}ar zic
```
