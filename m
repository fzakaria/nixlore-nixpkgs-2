From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pforth: allow cross-compile
Date: Mon, 10 Jul 2023 17:16:38 +0000
Message-ID: <242507.rc1258617682@nixpkgs.nixlore.dev>
In-Reply-To: <242507.rc1257646492@nixpkgs.nixlore.dev>
References: <242507@nixpkgs.nixlore.dev> <242507.rc1257646492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242507#discussion_r1258617682
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/pforth/default.nix b/pkgs/development/compilers/pforth/default.nix
> @@ -14,14 +15,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  preBuild = ''
> -    cd platforms/unix
> +  # We build the dictionary in a cross-compile compatible way.
> +  # For that, we perform steps, that the Makefile would otherwise do.
> +  buildPhase = ''
> +    runHook preBuild
> +    make -C platforms/unix pfdicapp
> +    (cd fth/

I updated the code. I just want to say that the subshell has the advantage, that you cannot forget to close it because omitting the `)` is a syntax error, but forgetting the `popd` is not. But it should be good enough for this case.
