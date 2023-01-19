From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: fix cross-compilation on darwin
Date: Thu, 19 Jan 2023 15:30:03 +0000
Message-ID: <211515.rc1081438857@nixpkgs.nixlore.dev>
In-Reply-To: <211515.patch.7584d9fbf87e@nixpkgs.nixlore.dev>
References: <211515@nixpkgs.nixlore.dev> <211515.patch.7584d9fbf87e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211515#discussion_r1081438857
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
> @@ -77,11 +77,13 @@ stdenv.mkDerivation rec {
> [...]
> -  '' + lib.optionalString stdenv.isDarwin ''
> -    install_name_tool -change @rpath/libzstd.1.dylib $out/lib/libzstd.1.dylib $bin/bin/pzstd
> -  '';
> +  '' + lib.optionalString buildContrib (
> +    ''
> +      cp contrib/pzstd/pzstd $bin/bin/pzstd
> +    '' + lib.optionalString stdenv.isDarwin ''
> +      install_name_tool -change @rpath/libzstd.1.dylib $out/lib/libzstd.1.dylib $bin/bin/pzstd

the cross compatible way to call this is `${stdenv.cc.bintools.targetPrefix}install_name_tool` according to grep (on aarch64-darwin cross at least)
`nix build ".#pkgsCross.aarch64-darwin.buildPackages.binutils"` contains the tool, maybe you can check if the x86_64-darwin binutils packages contain it
