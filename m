From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeimage: fix for darwin
Date: Thu, 22 Apr 2021 13:00:12 +0000
Message-ID: <120124.rc618378114@nixpkgs.nixlore.dev>
In-Reply-To: <120124.rc618212597@nixpkgs.nixlore.dev>
References: <120124@nixpkgs.nixlore.dev> <120124.rc618212597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120124#discussion_r618378114
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -29,6 +29,10 @@ stdenv.mkDerivation {
>  
>    preInstall = ''
>      mkdir -p $INCDIR $INSTALLDIR
> +  ''
> +  # Workaround for Makefiles.osx not using ?=
> +  + ''
> +    makeFlagsArray=( "INCDIR=$INCDIR" "INSTALLDIR=$INSTALLDIR" )

The plus was there to avoid dependency on the contents of the comment.
