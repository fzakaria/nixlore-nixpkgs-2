From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djgpp: init at 12.2.0
Date: Sun, 11 Jun 2023 23:08:21 +0000
Message-ID: <237151.rc1225949739@nixpkgs.nixlore.dev>
In-Reply-To: <237151.patch.0eb5ca0a1e94@nixpkgs.nixlore.dev>
References: <237151@nixpkgs.nixlore.dev> <237151.patch.0eb5ca0a1e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237151#discussion_r1225949739
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/djgpp/default.nix b/pkgs/development/compilers/djgpp/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +      ln -s "${mpc}"        "${baseNameOf mpc.url}"
> +      ln -s "${mpfr}"       "${baseNameOf mpfr.url}"
> +    )
> +    DJGPP_PREFIX=$out ./build-djgpp.sh ${buildVersion}
> +  '';
> +
> +  postInstall = ''
> +    cd $out/*-pc-msdosdjgpp/bin

I suggest pushd/popd here.

Also, what is this directory? Shouldn't it be automagically set to $out/bin?
