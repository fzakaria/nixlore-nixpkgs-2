From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Sat, 29 Aug 2020 16:58:05 +0000
Message-ID: <94637.rc479668719@nixpkgs.nixlore.dev>
In-Reply-To: <94637.rc478064478@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev> <94637.rc478064478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#discussion_r479668719
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -145,7 +145,7 @@ stdenv.mkDerivation {
>          ln -s $ldPath/${targetPrefix}as $out/bin/${targetPrefix}as
>        fi
>  
> -    '' + (if !useMacosReexportHack then ''
> +    '' + (if !useMacosReexportHack then optionalString (!targetPlatform.isDarwin) ''

OK yeah that makes sense. `bintutils` is different than `stdenv.cc.bintools`, and the latter what what I was talking about and the the thing actually used on Darwin. We might in thte future make the script general robust to missing stuff, in which case `binutils` wouldn't have broken wrapper but just would be missing the things provided by `cctools` altogether.
