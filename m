From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Fri, 14 Apr 2023 17:51:43 +0000
Message-ID: <225191.rc1167133353@nixpkgs.nixlore.dev>
In-Reply-To: <225191.patch.ad003f41c1f6@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev> <225191.patch.ad003f41c1f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#discussion_r1167133353
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnat-bootstrap/default.nix b/pkgs/development/compilers/gnat-bootstrap/default.nix
> @@ -70,23 +89,29 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = ''
>      mkdir -p $out
>      cp -ar * $out/
> +  '' + lib.optionalString (majorVersion == 4) ''
> +    if [[ ${majorVersion} == 4 ]]; then
> +      mv $out/bin/gnatgcc_2wrap $out/bin/gnatgcc
> +      ln -s $out/bin/gnatgcc $out/bin/gcc
> +    fi

```suggestion
    mv $out/bin/gnatgcc_2wrap $out/bin/gnatgcc
    ln -s $out/bin/gnatgcc $out/bin/gcc
```

It's already guarded by `lib.optionalString` so no reason to check the version again...
