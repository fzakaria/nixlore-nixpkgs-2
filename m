From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: copy libgcc_s.so from .lib output if it exists
Date: Sun, 15 Jan 2023 16:57:51 +0000
Message-ID: <209055.rc1070641284@nixpkgs.nixlore.dev>
In-Reply-To: <209055.patch.76f5618e1e59@nixpkgs.nixlore.dev>
References: <209055@nixpkgs.nixlore.dev> <209055.patch.76f5618e1e59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209055#discussion_r1070641284
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
> @@ -76,11 +76,16 @@ in
> [...]
>            # the .so It used to be a symlink, but now it is a script
> -          cp -a ${stdenv.cc.cc}/lib/libgcc_s.so $out/lib/libgcc_s.so
> +          cp -a ${lib.getLib stdenv.cc.cc}/lib/libgcc_s.so $out/lib/libgcc_s.so
> +          # wipe out reference to previous libc it was built against
> +          chmod +w $out/lib/libgcc_s.so.1
> +          # rely on default RUNPATHs of the binary and other libraries
> +          # Do no force-pull wrong glibc.
> +          patchelf --remove-rpath $out/lib/libgcc_s.so.1

Note that `patchelf --remove-rpath` [doesn't quite completely remove](https://github.com/NixOS/patchelf/issues/453) the RPATH.  Unfortunately the [fix](https://github.com/NixOS/patchelf/pull/454) won't be in the bootstrap-files.  I've been using `--set-rpath ""` as a workaround.
