From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: show informative error when targeting unsupported capability
Date: Fri, 26 May 2023 08:13:17 +0000
Message-ID: <234097.rc1206400007@nixpkgs.nixlore.dev>
In-Reply-To: <234097.patch.02492d7a86e7@nixpkgs.nixlore.dev>
References: <234097@nixpkgs.nixlore.dev> <234097.patch.02492d7a86e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234097#discussion_r1206400007
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
> @@ -136,10 +142,15 @@ let
> [...]
>    };
>  
>  in
> +# All of the requested config.cudaCapabilities *must* be in supportedCapabilities.
> +assert asserts.assertMsg
> +  (unsupportedCapabilities == [ ])
> +  ("CUDA version ${cudaVersion} does not support the following requested capabilities: "
> +    + strings.concatStringsSep ", " unsupportedCapabilities);

There's been recently a discussion about moving asserts into `meta.broken` in the pytorch expression, and I'm now unsure if we should keep introducing new asserts into `cudaPackages`. The two concerns are:

1. The user cannot disable the assert in their overlay (fixed by introducing some `config.cudaAllowUnsupportedCapabilities`)
2. We could get a good error message displayed in the wrong place

But looking at your `nix build .#magma` example, I actually like the output: the distance between "CUDA does not support ..." and "evaluating attribute 'cmakeFlags' of derivation 'magma-2.7.1'" is just a few lines. That's pretty easy to read?

What happens if you try to `nix build .#python3Packages.torch` which consumes the broken `magma`?
