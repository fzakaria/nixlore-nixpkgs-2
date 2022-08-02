From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add ELFvx ABIs for PowerPC64
Date: Tue, 02 Aug 2022 07:38:55 +0000
Message-ID: <182807.rc935217850@nixpkgs.nixlore.dev>
In-Reply-To: <182807.rc931699178@nixpkgs.nixlore.dev>
References: <182807@nixpkgs.nixlore.dev> <182807.rc931699178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182807#discussion_r935217850
X-GitHub-Login: minijackson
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

My original thought was that `gnuabielfv1` is for ELFv1, `gnuabielfv2` is for ELFv2, and `gnu` is for "whatever the default in GCC defines", but after reflection, I think it doesn't add any value, and I think right in that it just adds confusion. I'll do a "gnu abi is ambiguous on ppc64" error message, like it's done for some arm systems.
