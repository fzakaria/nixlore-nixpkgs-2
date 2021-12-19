From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghcHEAD: refine enableDwarf platform condition for darwin
Date: Sun, 19 Dec 2021 21:13:42 +0000
Message-ID: <150177.rc772001599@nixpkgs.nixlore.dev>
In-Reply-To: <150177.rc771989713@nixpkgs.nixlore.dev>
References: <150177@nixpkgs.nixlore.dev> <150177.rc771989713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150177#discussion_r772001599
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -12,9 +12,10 @@
>    libffi ? null
>  
>    # Libdw.c only supports x86_64, i686 and s390x
> -, enableDwarf ? stdenv.targetPlatform.isx86 &&
> -                !stdenv.targetPlatform.isDarwin &&
> -                !stdenv.targetPlatform.isWindows
> +, enableDwarf ? (stdenv.targetPlatform.isx86 &&

Oops, thanks.
