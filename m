From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Mon, 08 Nov 2021 09:23:49 +0000
Message-ID: <143525.rc744537165@nixpkgs.nixlore.dev>
In-Reply-To: <143525.patch.14c30c8521a8@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev> <143525.patch.14c30c8521a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#discussion_r744537165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/libtorch/bin.nix b/pkgs/development/libraries/science/math/libtorch/bin.nix
> @@ -67,57 +67,36 @@ in stdenv.mkDerivation {
> [...]
> +    done
> +    for f in $(ls $out/lib/*.dylib); do
> +      install_name_tool -id $out/lib/$(basename $f) $f || true
> +      for rpath in $(otool -L $f | grep rpath | awk '{print $1}');do
> +        install_name_tool -change $rpath $out/lib/$(basename $rpath) $f
> +      done
> +      if otool -L $f | grep /usr/lib/libc++ >& /dev/null ;then
> +        install_name_tool -change /usr/lib/libc++.1.dylib  ${libcxx-for-libtorch.outPath}/lib/libc++.1.0.dylib $f

```suggestion
        install_name_tool -change /usr/lib/libc++.1.dylib ${libcxx-for-libtorch.outPath}/lib/libc++.1.0.dylib $f
```
