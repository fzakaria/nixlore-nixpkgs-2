From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: copy libgcc_s.so from .lib output if it exists
Date: Wed, 11 Jan 2023 07:43:24 +0000
Message-ID: <209055.rc1066663707@nixpkgs.nixlore.dev>
In-Reply-To: <209055.rc1064489261@nixpkgs.nixlore.dev>
References: <209055@nixpkgs.nixlore.dev> <209055.rc1064489261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209055#discussion_r1066663707
X-GitHub-Login: ghost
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

> Do we really need to nuke the references?

I'm pretty sure we do not need to.

I rebased on this PR but reverted the three lines above in 6ddfd418b2d9dc8fa4e6954274e15e9890218ea1.  The [result](https://github.com/NixOS/nixpkgs/pull/209870) builds correctly at 9c7e9ef256714455914180c0bcb434e014e5b75a on `x86_64` and `powerpc64le`.
