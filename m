From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] lib.systems.parse: remove now-unnecessary windows hackery
Date: Mon, 14 Aug 2023 12:26:18 +0000
Message-ID: <249090.rc1293393464@nixpkgs.nixlore.dev>
In-Reply-To: <249090.patch.e1015c75d5cd@nixpkgs.nixlore.dev>
References: <249090@nixpkgs.nixlore.dev> <249090.patch.e1015c75d5cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249090#discussion_r1293393464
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

I think this *should* be possible to eliminate. You changed the normal form so the config we used in in `examples.nix` is in normal form. I would like to instead start migrating us to use `...-windows-gnu` for the `config` in `examples`, and keep `...-windows-gnu` as the normal form.
