From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: add missing dependencies
Date: Thu, 22 Oct 2020 22:54:47 +0000
Message-ID: <95675.rc510502661@nixpkgs.nixlore.dev>
In-Reply-To: <95675.rc508024596@nixpkgs.nixlore.dev>
References: <95675@nixpkgs.nixlore.dev> <95675.rc508024596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95675#discussion_r510502661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -36,17 +36,15 @@ stdenv.mkDerivation rec {
> [...]
>      file()  { ${file}/bin/file      "$@"; }\
>      awk()   { ${gawk}/bin/awk       "$@"; }\
> -    sort()  { ${coreutils}/bin/sort "$@"; }\
>      xset()  { ${xset}/bin/xset      "$@"; }\
>      perl()  { PERL5LIB=${perlPath} ${perlPackages.perl}/bin/perl "$@"; }\
>      mimetype() { ${perlPackages.FileMimeInfo}/bin/mimetype "$@"; }\
> -    PATH=$PATH:'"$out"'/bin\
> +    PATH=$PATH:'$out'/bin:${coreutils}/bin\

At least the following executables are used from coreutils: head, wc, tr, touch, test, tail. I think it is fine to pollute the ``$PATH`` with all those binaries or we wrap here for days.
