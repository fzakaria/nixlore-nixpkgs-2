From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blisp: unstable-2023-06-03 -> 0.0.4
Date: Sun, 10 Sep 2023 20:23:45 +0000
Message-ID: <254311.rc1320856035@nixpkgs.nixlore.dev>
In-Reply-To: <254311.rc1320848475@nixpkgs.nixlore.dev>
References: <254311@nixpkgs.nixlore.dev> <254311.rc1320848475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254311#discussion_r1320856035
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/blisp/default.nix b/pkgs/development/embedded/blisp/default.nix
> @@ -31,12 +32,16 @@ stdenv.mkDerivation {
> [...]
> +  };
> +
>    meta = with lib; {
> -    description = "ISP tool & library for Bouffalo Labs RISC-V Microcontrollers and SoCs";
> +    description = "An In-System-Programming (ISP) tool & library for Bouffalo Labs RISC-V Microcontrollers and SoCs";
>      license = licenses.mit;
>      homepage = "https://github.com/pine64/blisp";
>      maintainers = [ maintainers.fortuneteller2k ];

I think we cat get away without setting `mainProgram` here given the only executable the package emits is equal to the `pname`. So `nix run` will do the right thing and `testVersion` as commented above will also fall back to using `pname`.
