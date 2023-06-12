From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djgpp: init at 12.2.0
Date: Mon, 12 Jun 2023 04:07:54 +0000
Message-ID: <237151.rc1226061990@nixpkgs.nixlore.dev>
In-Reply-To: <237151.rc1225949739@nixpkgs.nixlore.dev>
References: <237151@nixpkgs.nixlore.dev> <237151.rc1225949739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237151#discussion_r1226061990
X-GitHub-Login: hughobrien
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

updated to use clearer logic
