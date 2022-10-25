From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: fix cross compile to aarch64
Date: Tue, 25 Oct 2022 08:15:56 +0000
Message-ID: <197676.rc1004151017@nixpkgs.nixlore.dev>
In-Reply-To: <197676.rc1004105892@nixpkgs.nixlore.dev>
References: <197676@nixpkgs.nixlore.dev> <197676.rc1004105892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197676#discussion_r1004151017
X-GitHub-Login: squalus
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

It's not obvious to me where to get these values. Grepping the tbb source didn't reveal as much as I expected. And I don't have a way to test that the other ones besides aarch64 work.
