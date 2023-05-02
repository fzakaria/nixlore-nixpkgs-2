From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.loongarch64-linux.freshBootstrapTools.bootstrapFiles: fix build
Date: Tue, 02 May 2023 15:04:40 +0000
Message-ID: <229289.rc1182681921@nixpkgs.nixlore.dev>
In-Reply-To: <229289.rc1181676237@nixpkgs.nixlore.dev>
References: <229289@nixpkgs.nixlore.dev> <229289.rc1181676237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229289#discussion_r1182681921
X-GitHub-Login: wegank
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

I've unresolved this, since I'm not sure why `libnsl*.so*` is only absent on loongarch64-linux, both native and cross.
