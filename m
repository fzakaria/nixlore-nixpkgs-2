From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmdstan: add aarch64-darwin support
Date: Tue, 03 Jan 2023 22:21:43 +0000
Message-ID: <208132.rc1061001817@nixpkgs.nixlore.dev>
In-Reply-To: <208132.patch.bcb37e4aca83@nixpkgs.nixlore.dev>
References: <208132@nixpkgs.nixlore.dev> <208132.patch.bcb37e4aca83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208132#discussion_r1061001817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cmdstan/default.nix b/pkgs/development/compilers/cmdstan/default.nix
> @@ -38,6 +31,11 @@ stdenv.mkDerivation rec {
>        src/test/interface/stansummary_test.cpp
>    '';
>  
> +  preConfigure = ''
> +    mkdir -p bin
> +    ln -s ${stanc}/bin/stanc bin/stanc

Is this really required? Can't we remove the static path instead?
