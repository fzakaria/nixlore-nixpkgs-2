From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Thu, 27 Aug 2020 03:53:04 +0000
Message-ID: <94637.rc478064478@nixpkgs.nixlore.dev>
In-Reply-To: <94637@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#discussion_r478064478
X-GitHub-Login: matthewbauer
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

I don't think this is right. We need to wrap ld in binutils to get the right ldflags.
