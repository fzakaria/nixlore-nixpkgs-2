From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rq: drop v8 input
Date: Fri, 16 Jul 2021 16:56:20 +0000
Message-ID: <130382.rc671399021@nixpkgs.nixlore.dev>
In-Reply-To: <130382.patch.f299d8b494dc@nixpkgs.nixlore.dev>
References: <130382@nixpkgs.nixlore.dev> <130382.patch.f299d8b494dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130382#discussion_r671399021
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rq/default.nix b/pkgs/development/tools/rq/default.nix
> @@ -13,8 +13,7 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "0071q08f75qrxdkbx1b9phqpbj15r79jbh391y32acifi7hr35hj";
>  
> -  buildInputs = [ llvmPackages.libclang v8 ]
> -  ++ lib.optionals stdenv.isDarwin [ libiconv ];
> +  buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];

You can drop the whole `buildInputs` since `libiconv` is no longer needed.
