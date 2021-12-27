From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-ce: multiple fixes and improvements
Date: Mon, 27 Dec 2021 22:36:22 +0000
Message-ID: <152379.rc775662917@nixpkgs.nixlore.dev>
In-Reply-To: <152379.patch.4d65523c6a96@nixpkgs.nixlore.dev>
References: <152379@nixpkgs.nixlore.dev> <152379.patch.4d65523c6a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152379#discussion_r775662917
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix b/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix
> @@ -108,55 +139,73 @@ let
> [...]
>      dontStrip = true;
> 
> -    preFixup = ''
> +    # Workaround for libssl.so.10 wanted by TruffleRuby
> +    # Resulting TruffleRuby cannot use `openssl` library.
> +    autoPatchelfIgnoreMissingDeps = stdenv.isDarwin;
> +
> +    preFixup = lib.optionalString (stdenv.isLinux) ''

`patchelf` only exists on Linux.
