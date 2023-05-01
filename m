From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.loongarch64-linux.freshBootstrapTools.bootstrapFiles: fix build
Date: Mon, 01 May 2023 15:54:51 +0000
Message-ID: <229289.rc1181676237@nixpkgs.nixlore.dev>
In-Reply-To: <229289.patch.c78d0d9d3901@nixpkgs.nixlore.dev>
References: <229289@nixpkgs.nixlore.dev> <229289.patch.c78d0d9d3901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229289#discussion_r1181676237
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
> @@ -69,7 +69,7 @@ in with pkgs; rec {
>          cp -d ${libc.out}/lib/libdl*.so* $out/lib
>          cp -d ${libc.out}/lib/librt*.so*  $out/lib
>          cp -d ${libc.out}/lib/libpthread*.so* $out/lib
> -        cp -d ${libc.out}/lib/libnsl*.so* $out/lib
> +        cp -d ${libc.out}/lib/libnsl*.so* $out/lib || true

Can we run this `cp` conditionally instead of ignoring errors?
