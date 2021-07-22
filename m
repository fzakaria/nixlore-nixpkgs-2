From: "balodja" <balodja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenModelica 1.17.0 package
Date: Thu, 22 Jul 2021 19:14:46 +0000
Message-ID: <122828.rc675095680@nixpkgs.nixlore.dev>
In-Reply-To: <122828.rc674663571@nixpkgs.nixlore.dev>
References: <122828@nixpkgs.nixlore.dev> <122828.rc674663571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122828#discussion_r675095680
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix b/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  # Our own configurePhase that accounts for omautoconf
> +  configurePhase = ''
> +    runHook preConfigure
> +    export configureFlags="''${configureFlags} --with-ombuilddir=$PWD/build --prefix=$prefix"
> +    ./configure --no-recursion $configureFlags;
> +    if ${if omautoconf then "true" else "false"}; then
> +      (cd ${omdir}; ./configure $configureFlags);
> +    fi

Thanks, done. f1292a953e5
