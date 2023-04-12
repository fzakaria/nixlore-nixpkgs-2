From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Wed, 12 Apr 2023 09:10:30 +0000
Message-ID: <225191.rc1163848466@nixpkgs.nixlore.dev>
In-Reply-To: <225191.patch.ad003f41c1f6@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev> <225191.patch.ad003f41c1f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#discussion_r1163848466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnat-bootstrap/default.nix b/pkgs/development/compilers/gnat-bootstrap/default.nix
> @@ -78,15 +96,22 @@ stdenv.mkDerivation rec {
> [...]
>      mkdir -p $out
>      cp -ar * $out/
> +
> +    if [[ ${majorVersion} == 4 ]]; then
> +      mv $out/bin/gnatgcc_2wrap $out/bin/gnatgcc
> +      ln -s $out/bin/gnatgcc $out/bin/gcc
> +    fi
>    ''

```suggestion
  '' + '' lib.optionalString (majorVersion == 4) ''
    mv $out/bin/gnatgcc_2wrap $out/bin/gnatgcc
    ln -s $out/bin/gnatgcc $out/bin/gcc
  ''
```
if we are already using nix variables, we can make this a little cleaner
