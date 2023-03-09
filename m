From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 09 Mar 2023 08:23:23 +0000
Message-ID: <209870.rc1130635982@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.7553d0fe2980@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.7553d0fe2980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1130635982
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -319,14 +319,19 @@ stdenv.mkDerivation {
> [...]
>  
>        # Pull in 'cc.out' target to get 'libstdc++fs.a'. It should be in
>        # 'cc.lib'. But it's a gcc package bug.
>        # TODO(trofi): remove once gcc is fixed to move libraries to .lib output.
>        echo "-L${gccForLibs}/${optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}"}/lib" >> $out/nix-support/cc-ldflags
>      ''
> +    # this ensures that when clang passes -lgcc_s to lld (as it does
> +    # when building e.g. firefox), lld is able to find libgcc_s.so

If you drop the backreference symlinks below:

```
      ln -s $libgcc/lib/libgcc_s.so   $lib/lib/
      ln -s $libgcc/lib/libgcc_s.so.1 $lib/lib/
```

then `-L${gccForLibs.libgcc}/lib"` would have a natural presence for most packages. Is it a fair statement?
