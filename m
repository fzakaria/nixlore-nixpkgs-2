From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] gnugrep: 3.7 -> 3.11
Date: Fri, 28 Apr 2023 13:01:49 +0000
Message-ID: <228714.rc1180377364@nixpkgs.nixlore.dev>
In-Reply-To: <228714@nixpkgs.nixlore.dev>
References: <228714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228714#discussion_r1180377364
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/bootstrap-tools-musl/scripts/unpack-bootstrap-tools.sh b/pkgs/stdenv/linux/bootstrap-tools-musl/scripts/unpack-bootstrap-tools.sh
> @@ -26,7 +26,7 @@ for i in $out/bin/* $out/libexec/gcc/*/*/*; do
>          ./patchelf --set-interpreter $LD_BINARY --set-rpath $out/lib --force-rpath "$i"
>  done
>  
> -for i in $out/lib/libpcre* $out/lib/libc.so; do
> +for i in $out/lib/libpcre2* $out/lib/libc.so; do

Similar to `glibc` case it has to handle our current `bootstrapTools` as well.
