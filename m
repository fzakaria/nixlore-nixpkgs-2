From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: init at 0.5.5
Date: Thu, 18 Nov 2021 14:54:46 +0000
Message-ID: <142772.rc752320971@nixpkgs.nixlore.dev>
In-Reply-To: <142772.rc752135403@nixpkgs.nixlore.dev>
References: <142772@nixpkgs.nixlore.dev> <142772.rc752135403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142772#discussion_r752320971
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zfp/default.nix b/pkgs/tools/compression/zfp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ++ lib.optional enableCuda "-DZFP_WITH_CUDA=ON"
> +    ++ lib.optional enableExamples "-DBUILD_EXAMPLES=ON"
> +    ++ lib.optional enableFortran "-DBUILD_ZFORP=ON"
> +    ++ lib.optional enableOpenMp "-DZFP_WITH_OPENMP=ON"
> +    ++ lib.optional enablePython "-DBUILD_ZFPY=ON"
> +    ++ (if enableUtilities then [ "-DBUILD_UTILITIES=ON" ] else [ "-DBUILD_UTILITIES=OFF" ]);
> +
> +  # makeFlags = lib.optional stdenv.isDarwin "LDFLAGS=-Wl,-install_name,$(out)/lib/libzfp.${version}.dylib";

I think that’s just left over from when I didn’t know how to properly fixLibraryNames for Darwin. It can be removed.
