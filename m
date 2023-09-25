From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Mon, 25 Sep 2023 01:57:04 +0000
Message-ID: <256884.rc1335308535@nixpkgs.nixlore.dev>
In-Reply-To: <256884.r1641201861@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev> <256884.r1641201861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#discussion_r1335308535
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/justbuild/default.nix b/pkgs/development/tools/build-managers/justbuild/default.nix
> @@ -0,0 +1,148 @@
> [...]
> +    cat << __EOF__ > .pkgconfig/gsl.pc
> +    Name: gsl
> +    Version: n/a
> +    Description: n/a
> +    URL: n/a
> +    Cflags: -I${microsoft-gsl}/include
> +    __EOF__
> +    export PKG_CONFIG_PATH=`pwd`/.pkgconfig:$PKG_CONFIG_PATH

Might be better to use the "safe" concatenation pattern for shell variables form https://github.com/NixOS/nixpkgs/pull/144671/files to avoid people copy-pasting this pattern and using it for variables where it's unsafe such as `LD_LIBRARY_PATH` (see https://github.com/NixOS/nixpkgs/issues/144646).

(I'm not saying it's unsafe for `PKG_CONFIG_PATH`, but copy-pasting is likely.)
