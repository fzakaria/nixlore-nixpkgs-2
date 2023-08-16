From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] lib.systems.parse: remove now-unnecessary windows hackery
Date: Wed, 16 Aug 2023 14:11:54 +0000
Message-ID: <249090.rc1295981097@nixpkgs.nixlore.dev>
In-Reply-To: <249090.rc1293393464@nixpkgs.nixlore.dev>
References: <249090@nixpkgs.nixlore.dev> <249090.rc1293393464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249090#discussion_r1295981097
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -496,7 +496,15 @@ rec {
> [...]
> +    # gnu-config considers "mingw32" and "cygwin" to be kernels.
> +    # This is obviously bogus, which is why nixpkgs has historically
> +    # parsed them differently.  However for regression testing
> +    # reasons (see lib/tests/triples.nix) we need to replicate this
> +    # quirk when unparsing in order to round-trip correctly.
> +    if      abi == abis.cygnus        then "${cpu.name}-${vendor.name}-cygwin"
> +    else if kernel == kernels.windows then "${cpu.name}-${vendor.name}-mingw32"
> +    else "${cpu.name}-${vendor.name}-${kernelName kernel}${optExecFormat}${optAbi}";

https://github.com/llvm/llvm-project/commit/edbdd2e5df8b59dac8ae5f45059407f8a79850d6 Ah I see, yes I only did 2 of these.
