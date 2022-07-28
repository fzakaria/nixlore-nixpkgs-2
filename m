From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add ELFvx ABIs for PowerPC64
Date: Thu, 28 Jul 2022 01:15:44 +0000
Message-ID: <182807.rc931699178@nixpkgs.nixlore.dev>
In-Reply-To: <182807.patch.b2e0e091c3f8@nixpkgs.nixlore.dev>
References: <182807@nixpkgs.nixlore.dev> <182807.patch.b2e0e091c3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182807#discussion_r931699178
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -94,7 +94,9 @@ in {
>                    ++ filterDoubles (matchAttrs { kernel = parse.kernels.linux; abi = parse.abis.gnueabi; })
>                    ++ filterDoubles (matchAttrs { kernel = parse.kernels.linux; abi = parse.abis.gnueabihf; })
>                    ++ filterDoubles (matchAttrs { kernel = parse.kernels.linux; abi = parse.abis.gnuabin32; })
> -                  ++ filterDoubles (matchAttrs { kernel = parse.kernels.linux; abi = parse.abis.gnuabi64; });
> +                  ++ filterDoubles (matchAttrs { kernel = parse.kernels.linux; abi = parse.abis.gnuabi64; })
> +                  ++ filterDoubles (matchAttrs { kernel = parse.kernels.linux; abi = parse.abis.gnuabielfv1; })
> +                  ++ filterDoubles (matchAttrs { kernel = parse.kernels.linux; abi = parse.abis.gnuabielfv2; });

Something tells me we're going to get burned by having both ~~`abis.gnuabi64`~~ `gnu`, `gnuabielfv1`, and `gnuabielfv2`.  One of them is always redundant, but which one is redundant depends on endianness (ugh).

Can we get away with dropping ~~`gnuabi64`~~ `gnu` on `powerpc64be`?

Edit: forgot that powerpc uses `gnu` rather than `gnuabi64`.
