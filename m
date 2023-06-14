From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djgpp: init at 12.2.0
Date: Wed, 14 Jun 2023 11:47:55 +0000
Message-ID: <237151.rc1229465459@nixpkgs.nixlore.dev>
In-Reply-To: <237151.patch.0eb5ca0a1e94@nixpkgs.nixlore.dev>
References: <237151@nixpkgs.nixlore.dev> <237151.patch.0eb5ca0a1e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237151#discussion_r1229465459
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/djgpp/default.nix b/pkgs/development/compilers/djgpp/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    ln -s "${s.mpc}"        "${baseNameOf s.mpc.url}"
> +    ln -s "${s.mpfr}"       "${baseNameOf s.mpfr.url}"
> +    popd
> +    DJGPP_PREFIX=$out ./build-djgpp.sh ${version}
> +  '';
> +
> +  extraBinDir = if i686Build then "i686-pc-msdosdjgpp" else "i586-pc-msdosdjgpp";
> +  postInstall = ''

If this `extraBinDir` is not used elsewhere,


```suggestion
  postInstall = let
    extraBinDir = if i686Build then "i686-pc-msdosdjgpp" else "i586-pc-msdosdjgpp";
  in ''
```
