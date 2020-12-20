From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Darwin support for directx-shader-compiler
Date: Sun, 20 Dec 2020 13:37:42 +0000
Message-ID: <107188.rc546378385@nixpkgs.nixlore.dev>
In-Reply-To: <107188.patch.be8a89e7845f@nixpkgs.nixlore.dev>
References: <107188@nixpkgs.nixlore.dev> <107188.patch.be8a89e7845f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107188#discussion_r546378385
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/directx-shader-compiler/default.nix b/pkgs/tools/graphics/directx-shader-compiler/default.nix
> @@ -36,14 +36,14 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      mkdir -p $out/bin $out/lib $dev/include
>      mv bin/dxc* $out/bin/
> -    mv lib/libdxcompiler.so* $out/lib/
> +    mv lib/libdxcompiler.so* lib/libdxcompiler.*dylib $out/lib/

This will not work as expected if either *.so files or *.dylib files are missing

I suggest reworking this into

```suggestion
    mv lib/libdxcompiler.so* $out/lib/ || :
    mv lib/libdxcompiler.*dylib $out/lib/ || :
```

or something similar
