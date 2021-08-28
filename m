From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: update, add tests; hxcpp: build static executables
Date: Sat, 28 Aug 2021 01:03:03 +0000
Message-ID: <135894.rc697781281@nixpkgs.nixlore.dev>
In-Reply-To: <135894.patch.67613f4f9ff4@nixpkgs.nixlore.dev>
References: <135894@nixpkgs.nixlore.dev> <135894.patch.67613f4f9ff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135894#discussion_r697781281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
> @@ -52,67 +53,62 @@ let
> [...]
> +          '&& 0'
> +
> +        for f in ${placeholder "out"}/lib/haxe/${withCommas libname}/${withCommas version}/{,project/libs/nekoapi/}bin/Linux{,64}/*; do
>            chmod +w "$f"
> -          patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker)   "$f" || true
> -          patchelf --set-rpath ${ lib.makeLibraryPath [ stdenv.cc.cc ] }  "$f" || true
> +          patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker)  "$f" || true
> +          patchelf --set-rpath       ${ lib.makeLibraryPath [ stdenv.cc.cc ] }  "$f" || true

```suggestion
          patchelf --set-rpath       ${lib.makeLibraryPath [ stdenv.cc.cc ]}  "$f" || true
```
