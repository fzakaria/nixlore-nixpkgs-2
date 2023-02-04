From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmedge: add darwin support
Date: Sat, 04 Feb 2023 03:27:08 +0000
Message-ID: <214448.rc1096473605@nixpkgs.nixlore.dev>
In-Reply-To: <214448.patch.f3c7172a2d13@nixpkgs.nixlore.dev>
References: <214448@nixpkgs.nixlore.dev> <214448.patch.f3c7172a2d13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214448#discussion_r1096473605
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wasmedge/default.nix b/pkgs/development/tools/wasmedge/default.nix
> @@ -18,25 +24,38 @@ llvmPackages.stdenv.mkDerivation rec {
> [...]
> +    Foundation
>    ];
>  
> -  nativeBuildInputs = [ cmake llvmPackages.lld ];
> -
> -  nativeCheckInputs = [ gtest ];
> +  nativeCheckInputs = [
> +    gtest

Or `checkInputs`? `gtest` is linked against at test time.
