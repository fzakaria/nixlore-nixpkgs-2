From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Thu, 27 Aug 2020 12:16:41 +0000
Message-ID: <94637.rc478373574@nixpkgs.nixlore.dev>
In-Reply-To: <94637.rc478064478@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev> <94637.rc478064478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#discussion_r478373574
X-GitHub-Login: antifuchs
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

Hm. I've been noodling about this one a while. [This comment on darwin's binutils](https://github.com/nixos/nixpkgs/blob/4073a8b20b3d65dbde91b746cceb61d189bba366/pkgs/os-specific/darwin/binutils/default.nix#L26) says it though: binutils on darwin doesn't provide `ld`, and shipping an `ld` in binutils-wrapper means anything that has the wrapper on `$PATH` will invoke a wrapper that then blindly tries to invoke an unwrapped binary that doesn't exist: The result is that on Darwin, you get "No such file or directory" from an `ld` that exists (the wrapper script) and get very confused.
