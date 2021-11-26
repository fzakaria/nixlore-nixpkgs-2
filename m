From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: init at 0.5.5
Date: Fri, 26 Nov 2021 03:54:55 +0000
Message-ID: <142772.rc757214540@nixpkgs.nixlore.dev>
In-Reply-To: <142772.rc735186382@nixpkgs.nixlore.dev>
References: <142772@nixpkgs.nixlore.dev> <142772.rc735186382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142772#discussion_r757214540
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zfp/default.nix b/pkgs/tools/compression/zfp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ++ lib.optional enableOpenMp "-DZFP_WITH_OPENMP=ON"
> +    ++ lib.optional enablePython "-DBUILD_ZFPY=ON"
> +    ++ (if enableUtilities then [ "-DBUILD_UTILITIES=ON" ] else [ "-DBUILD_UTILITIES=OFF" ]);
> +
> +  # makeFlags = lib.optional stdenv.isDarwin "LDFLAGS=-Wl,-install_name,$(out)/lib/libzfp.${version}.dylib";
> +
> +  preConfigure = ''
> +    export cmakeFlags="-DCMAKE_RUNTIME_OUTPUT_DIRECTORY=$out/bin -DCMAKE_LIBRARY_OUTPUT_DIRECTORY=$out/lib -DCMAKE_ARCHIVE_OUTPUT_DIRECTORY=$out/lib $cmakeFlags"

The problem I run into is that it doesn't recognize "$out" or "${out}" (either it tries to escape it or gives me undefined variable, respectively).
