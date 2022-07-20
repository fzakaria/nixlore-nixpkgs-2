From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvc3: unbreak on darwin
Date: Wed, 20 Jul 2022 21:17:39 +0000
Message-ID: <182056.rc926062215@nixpkgs.nixlore.dev>
In-Reply-To: <182056.patch.fa917a6f8c36@nixpkgs.nixlore.dev>
References: <182056@nixpkgs.nixlore.dev> <182056.patch.fa917a6f8c36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182056#discussion_r926062215
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cvc3/default.nix b/pkgs/applications/science/logic/cvc3/default.nix
> @@ -13,6 +13,24 @@ stdenv.mkDerivation rec {
> [...]
> +  # configure:3774: checking for gmp
> +  # configure:3793: g++ -o conftest -I/nix/store/lwqndzvzrdnrw7gbh7q4wl1w0i72d2cv-gmp-with-cxx-6.2.1-dev/include   conftest.cpp -lgmp
> +  # -L/nix/store/9flawn1k59bmvs1x3xndbg29kq72610m-gmp-with-cxx-6.2.1/lib >&5
> +  # /private/tmp/nix-build-cvc3-2.4.1.drv-0/cc21OfBQ.s:13:15: error: index must be an integer in range [-256, 255].
> +  #         ldr     x1, [x1, ___stack_chk_guard];momd
> +  #                          ^
> +  # /private/tmp/nix-build-cvc3-2.4.1.drv-0/cc21OfBQ.s:20:15: error: index must be an integer in range [-256, 255].
> +  #         ldr     x0, [x0, ___stack_chk_guard];momd

Not sure we need the build error in the comment. It's quite big and messy.
