From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djgpp: init at 12.2.0
Date: Wed, 14 Jun 2023 21:41:46 +0000
Message-ID: <237151.rc1230200378@nixpkgs.nixlore.dev>
In-Reply-To: <237151.patch.0eb5ca0a1e94@nixpkgs.nixlore.dev>
References: <237151@nixpkgs.nixlore.dev> <237151.patch.0eb5ca0a1e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237151#discussion_r1230200378
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/djgpp/default.nix b/pkgs/development/compilers/djgpp/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    ln -s "${s.mpfr}"       "${s.mpfr.name}"
> +    popd
> +    DJGPP_PREFIX=$out ./build-djgpp.sh ${version}
> +    runHook postBuild
> +  '';
> +
> +  postInstall = let
> +    extraBinDir = if i686Build then "i686-pc-msdosdjgpp" else "i586-pc-msdosdjgpp";

This is even easier:


```suggestion
    extraBinDir = "${targetArchitecture}-pc-msdosdjgpp";
```
