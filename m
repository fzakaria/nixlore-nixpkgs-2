From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide (darwin): fix or enable darwin build for many packages (6)
Date: Wed, 17 Mar 2021 17:38:44 +0000
Message-ID: <116600.rc596245761@nixpkgs.nixlore.dev>
In-Reply-To: <116600.patch.3a05aac83655@nixpkgs.nixlore.dev>
References: <116600@nixpkgs.nixlore.dev> <116600.patch.3a05aac83655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116600#discussion_r596245761
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/cdi2iso/default.nix b/pkgs/tools/cd-dvd/cdi2iso/default.nix
> @@ -9,16 +9,20 @@ stdenv.mkDerivation rec {
>      sha256 = "0fj2fxhpr26z649m0ph71378c41ljflpyk89g87x8r1mc4rbq3kh";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace Makefile --replace "gcc" "${stdenv.cc.targetPrefix}cc"

$CC?
