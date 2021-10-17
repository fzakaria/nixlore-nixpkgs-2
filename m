From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix pkgsMusl.rustc build
Date: Sun, 17 Oct 2021 13:05:01 +0000
Message-ID: <141972.rc730412517@nixpkgs.nixlore.dev>
In-Reply-To: <141972.rc730410717@nixpkgs.nixlore.dev>
References: <141972@nixpkgs.nixlore.dev> <141972.rc730410717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141972#discussion_r730412517
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -31,7 +32,9 @@ rec {
>        license = [ licenses.mit licenses.asl20 ];
>      };
>  
> +    nativeBuildInputs = lib.optional (!stdenv.isDarwin) autoPatchelfHook;
>      buildInputs = [ bash ]
> +      ++ lib.optionals (!stdenv.isDarwin) [ gcc.cc.lib zlib ]

ah, right libgcc_s :|
