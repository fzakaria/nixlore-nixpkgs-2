From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Mon, 25 Sep 2023 02:05:06 +0000
Message-ID: <256884.rc1335311162@nixpkgs.nixlore.dev>
In-Reply-To: <256884.r1641201861@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev> <256884.r1641201861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#discussion_r1335311162
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/justbuild/default.nix b/pkgs/development/tools/build-managers/justbuild/default.nix
> @@ -0,0 +1,148 @@
> [...]
> +    runHook preBuild
> +
> +    mkdir .distfiles
> +    ln -s ${bazelapi} .distfiles/e1fe21be4c9ae76269a5a63215bb3c72ed9ab3f0.tar.gz
> +    ln -s ${googleapi} .distfiles/2f9af297c84c55c8b871ba4495e01ade42476c92.tar.gz
> +
> +    mkdir .pkgconfig
> +    cat << __EOF__ > .pkgconfig/gsl.pc

Note that the GNU Scientific Library also provides `gsl.pc`:
```
 % find $(nix-build --no-out-link '<nixpkgs>' -A gsl.dev) | grep 'gsl\.pc'
/nix/store/axpj5mbci2yhsg41gvanvwmgskl7frky-gsl-2.7.1-dev/lib/pkgconfig/gsl.pc
```
If justbuild wanted to find that via pkg-config, it might magically not work (I suppose it would find ours defined here because it's first in `PKG_CONFIG_PATH`?).

I guess we can comment that this likely won't be a problem because justbuild is unlikely to depend on a GPL math library.
