From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: fix cross compile to aarch64
Date: Tue, 25 Oct 2022 08:17:08 +0000
Message-ID: <197676.rc1004152264@nixpkgs.nixlore.dev>
In-Reply-To: <197676.rc1004105892@nixpkgs.nixlore.dev>
References: <197676@nixpkgs.nixlore.dev> <197676.rc1004105892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197676#discussion_r1004152264
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = lib.optionals stdenv.cc.isClang [
>      "compiler=clang"
> -  ];
> +  ] ++ (lib.optional ((stdenv.buildPlatform != stdenv.hostPlatform) && stdenv.hostPlatform.isAarch64) "arch=arm64");

Just make a mapping with only `intel64` and `arm64`, and throw an error for other unsupported platforms should be fine.
