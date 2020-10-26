From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: add missing dependencies
Date: Mon, 26 Oct 2020 04:00:07 +0000
Message-ID: <95675.rc511708768@nixpkgs.nixlore.dev>
In-Reply-To: <95675.rc508024596@nixpkgs.nixlore.dev>
References: <95675@nixpkgs.nixlore.dev> <95675.rc508024596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95675#discussion_r511708768
X-GitHub-Login: jtojnar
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

Having xdg-utils contaminate the environment is bad because it can be confusing. Imagine opening a nix file in a text editor using `xdg-open` and then testing it in a terminal opened from the text editor. Now, arguably, users will likely have coreutils installed so this is more important when adding other programs to `PATH`, or when exporting other environment variables but we should still keep it in mind. Ideally we would use something like @abathur’s [resholved](https://github.com/abathur/resholve).
