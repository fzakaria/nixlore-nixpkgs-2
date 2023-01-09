From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: copy libgcc_s.so from .lib output if it exists
Date: Mon, 09 Jan 2023 10:33:50 +0000
Message-ID: <209055.rc1064489261@nixpkgs.nixlore.dev>
In-Reply-To: <209055.patch.76f5618e1e59@nixpkgs.nixlore.dev>
References: <209055@nixpkgs.nixlore.dev> <209055.patch.76f5618e1e59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209055#discussion_r1064489261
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

```suggestion
```

I don't think we should do that.  It bypasses this important alarm system:

https://github.com/NixOS/nixpkgs/blob/31819ec0e7ba7c0e382fe5cc2a64af954dcaa6a3/pkgs/stdenv/linux/default.nix#L511
