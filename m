From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix android prebuilt toolchains
Date: Fri, 18 Feb 2022 16:24:07 +0000
Message-ID: <160554.rc810151944@nixpkgs.nixlore.dev>
In-Reply-To: <160554.patch.2408ef3c6faa@nixpkgs.nixlore.dev>
References: <160554@nixpkgs.nixlore.dev> <160554.patch.2408ef3c6faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160554#discussion_r810151944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -21,62 +24,121 @@ let
> [...]
> +      echo "INPUT(-lc++_static)" > $out/lib/libc++.a
> +
> +      ln -s $out/toolchain/bin $out/bin
> +      ln -s $out/toolchain/${targetInfo.triple}/bin/* $out/bin/
> +      for f in $out/bin/${targetInfo.triple}-*; do
> +        ln -s $f ''${f/${targetInfo.triple}-/${targetConfig}-}
> +      done
> +      for f in `find $out/toolchain -type d -name ${targetInfo.triple}`; do

```suggestion
      for f in $(find $out/toolchain -type d -name ${targetInfo.triple}); do
```
backticks are legacy.
