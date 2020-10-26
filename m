From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: add missing dependencies
Date: Mon, 26 Oct 2020 19:20:49 +0000
Message-ID: <95675.rc512210276@nixpkgs.nixlore.dev>
In-Reply-To: <95675.rc508024596@nixpkgs.nixlore.dev>
References: <95675@nixpkgs.nixlore.dev> <95675.rc508024596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95675#discussion_r512210276
X-GitHub-Login: abathur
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

I haven't read context here so I'm commenting generally: 

I don't want you to be stuck waiting for resholve to land in Nixpkgs (and hate me if it takes a bit).

But, if resholve does *solve* a problem here without needing any new features, I don't think it would take "months" and I'm open to discussing timelines/priorities. 

It shouldn't be too hard to add resholve temporarily to test it out. It has a good core of functionality, and it works for a living in my own profile and in Graham's. I even considered it ready for inclusion earlier this year, but the override API's grown into a bit of a haphazard kitchen sink that I've decided to fix before calling an initial release.



 It is basically at the top of my "priority" list, but some "urgent" projects are taking all of its sunlight.
