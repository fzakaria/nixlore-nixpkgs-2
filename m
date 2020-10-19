From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: add missing dependencies
Date: Mon, 19 Oct 2020 19:56:20 +0000
Message-ID: <95675.rc508024596@nixpkgs.nixlore.dev>
In-Reply-To: <95675.patch.68559e2820ec@nixpkgs.nixlore.dev>
References: <95675@nixpkgs.nixlore.dev> <95675.patch.68559e2820ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95675#discussion_r508024596
X-GitHub-Login: raboof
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

It seems this was previously not done to avoid polluting `$PATH` (https://github.com/NixOS/nixpkgs/issues/25511#issuecomment-300818382).

I think your argument that xdg-utils scripts will expect other coreutils commands, like head and basename, to be present is reasonable.

Another approach might be to process those xdg scripts to point to the specific tool implementations they expect (e.g. busybox or coreutils), but given that this derivation already pulls in coreutils it seems reasonable to just leverage those.
