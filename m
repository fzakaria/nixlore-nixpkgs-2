From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: 0.5.5 -> 1.0.0, fix issues
Date: Wed, 16 Nov 2022 18:17:28 +0000
Message-ID: <199892.rc1024352487@nixpkgs.nixlore.dev>
In-Reply-To: <199892.rc1023559127@nixpkgs.nixlore.dev>
References: <199892@nixpkgs.nixlore.dev> <199892.rc1023559127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199892#discussion_r1024352487
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zfp/default.nix b/pkgs/tools/compression/zfp/default.nix
> @@ -25,27 +24,24 @@ stdenv.mkDerivation rec {
> [...]
> -    ++ lib.optionals targetPlatform.isDarwin [
> -      "-DCMAKE_INSTALL_BINDIR=bin"
> -      "-DCMAKE_INSTALL_LIBDIR=lib"
> -    ]
> -    ++ lib.optional enableCfp "-DBUILD_CFP=ON"
> +  ] ++ lib.optional enableCfp "-DBUILD_CFP=ON"
>      ++ lib.optional enableCuda "-DZFP_WITH_CUDA=ON"
> -    ++ lib.optional enableExamples "-DBUILD_EXAMPLES=ON"

I like things being explicit generally, but I don't mind either way.
