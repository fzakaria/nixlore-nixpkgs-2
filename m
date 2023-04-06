From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.bin.core{,-big}: fix cross compilation
Date: Thu, 06 Apr 2023 04:06:22 +0000
Message-ID: <223303.rc1159261136@nixpkgs.nixlore.dev>
In-Reply-To: <223303.patch.089675b38b03@nixpkgs.nixlore.dev>
References: <223303@nixpkgs.nixlore.dev> <223303.patch.089675b38b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223303#discussion_r1159261136
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -207,7 +218,16 @@ core-big = stdenv.mkDerivation { #TODO: upmendex
> [...]
>    postConfigure = let
>      luajit = lib.optionalString withLuaJIT ",luajit";
> -  in ''
> +  in
> +  lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform)
> +  # without this, the native builds attempt to use the binary
> +  # ${target-triple}-gcc, but we need to use the wrapper script that ensures
> +  # the use of the correct libgcc.

```suggestion
  # the use of the correct gcc.
```

Unless you really meant `libgcc_s.so`... if you did please explain further because I don't quite follow there.
