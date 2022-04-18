From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unpack-bootstrap-tools.sh: use patchelf to undo nuke-refs and nothing else
Date: Mon, 18 Apr 2022 08:54:15 +0000
Message-ID: <161925.rc851984386@nixpkgs.nixlore.dev>
In-Reply-To: <161925.rc851718432@nixpkgs.nixlore.dev>
References: <161925@nixpkgs.nixlore.dev> <161925.rc851718432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161925#discussion_r851984386
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh b/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
> @@ -21,18 +21,29 @@ fi
> [...]
>      if [ -z "${i##*/liblto*}" ]; then continue; fi
>      echo patching "$i"
> -    LD_LIBRARY_PATH=$out/lib $LD_BINARY \
> +    LD_LIBRARY_PATH=lib $LD_BINARY \
>          ./patchelf --set-interpreter $LD_BINARY --set-rpath $out/lib --force-rpath "$i"
>  done
>  
> -for i in $out/lib/librt-*.so $out/lib/libpcre*; do

The line you highlighted was adding an RPATH to `librt.so`, which does not have an RPATH.

The unexplained reason why this worked is that every binary in the bootstrap-files is linked to `librt.so` (either directly or indirectly).  So every binary in the bootstrap-files would end up loading `librt.so`, and the RPATH from `librt.so` would therefore get included in the "aggregate RPATH" for the binary.  This is why we were getting away with leaving so many `nuke-refs`'d references to `/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-...` laying around.

If `librt.so` gets patched, and if the unstated assumption that every binary is linked to it (directly or indirectly), then I think that `patchelf`'ing `libpcre.so` is unnecessary.  I can check this in the morning if knowing would be useful.

In general the reason why the current `unpack-bootstrap-tools.sh`'s use of `patchelf` works involves a lot of unexplained reasoning like this.  It works, but it is really hard to understand *why* it works.

The main benefit of this PR is to make the reasoning really simple and straightforward: we replace all of the `/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-...` references created by `nuke-refs` (with one exception: `libgcc_s.so`, which is explained in [this comment](https://github.com/NixOS/nixpkgs/blob/a9e0e1ea21675baddaac63ee1887b9763cd39702/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh#L40)), and do nothing else.

If it would help, I could rewrite the script to not only check that the `.so` has an RPATH before `patchelf`ing it, but also checks that the RPATH is `/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-...`.  This would bring us even closer to the goal of "undo what `nuke-refs` did and do nothing else".
