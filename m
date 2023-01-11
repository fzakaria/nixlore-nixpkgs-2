From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: copy libgcc_s.so from .lib output if it exists
Date: Wed, 11 Jan 2023 08:28:23 +0000
Message-ID: <209055.rc1066700264@nixpkgs.nixlore.dev>
In-Reply-To: <209055.rc1064489261@nixpkgs.nixlore.dev>
References: <209055@nixpkgs.nixlore.dev> <209055.rc1064489261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209055#discussion_r1066700264
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
> @@ -75,11 +75,14 @@ callPackage ./common.nix { inherit stdenv; } {
> [...]
> -          cp ${stdenv.cc.cc}/lib/libgcc_s.so.1 $out/lib/libgcc_s.so.1
> +          cp ${lib.getLib stdenv.cc.cc}/lib/libgcc_s.so.1 $out/lib/libgcc_s.so.1
>            # the .so It used to be a symlink, but now it is a script
> -          cp -a ${stdenv.cc.cc}/lib/libgcc_s.so $out/lib/libgcc_s.so
> +          cp -a ${lib.getLib stdenv.cc.cc}/lib/libgcc_s.so $out/lib/libgcc_s.so
> +          # wipe out reference to previous libc it was built against
> +          chmod +w $out/lib/libgcc_s.so.1
> +          patchelf --set-rpath $out/lib $out/lib/libgcc_s.so.1

`github` say that commit is not a part of any branch. Which `gcc` your branch copies `libgcc_s.so.1`? `bootstrapTools` one of built against available `glibc`?

`bootstrapTools` one already has references nuked as part of final tarball generation.

If we use local `gcc` that does contain reference to `glibc` it was built with (like one added in https://github.com/NixOS/nixpkgs/pull/209063). If it's copied from first `gcc` built by `bootstrapTools` `glibc` then reference checker detects it as:

```
$ nix build --no-link -f. stdenv
error: output '/nix/store/6f8pxzlxkd67ph679axs2ghsxdgsca03-stdenv-linux' is not allowed to refer to the following paths:
         /nix/store/g23g6pxvfilnx50ray41ry35d5vmx5dj-bootstrap-tools
         /nix/store/lan2w3ab1mvpxj3ppiw2sizh8i7rpz7s-busybox
         /nix/store/nm7fxi26avig3arwpasfy0avfwyb41i3-bootstrap-stage0-glibc-bootstrap
```

I think fixes like https://github.com/NixOS/nixpkgs/pull/209153 might affect library lookup order by using correct gcc's library and make it more prominent.
