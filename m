From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: show informative error when targeting unsupported capability
Date: Tue, 30 May 2023 15:21:58 +0000
Message-ID: <234097.rc1210448788@nixpkgs.nixlore.dev>
In-Reply-To: <234097.rc1206400007@nixpkgs.nixlore.dev>
References: <234097@nixpkgs.nixlore.dev> <234097.rc1206400007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234097#discussion_r1210448788
X-GitHub-Login: ConnorBaker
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

> Is there any mechanism to provide a message along with `meta.broken` status? Or perhaps an option to provide a warning instead of an assert?

There is, I think -- we could compute a term `isBroken` which we pass to `meta.broken`, but wrap it in one of the [`lib.warnIf` family](https://teu5us.github.io/nix-lib.html#lib.trivial.warnif). That would allow us to warn the user that this is unsupported, but would not break the build with an assert (rather it would be broken by way of being marked as broken, and have a message printed).

I'll try to refactor to do that as an example -- the goal being to mark a version of cudaPackages as broken for a certain configuration if there are no valid requested capabilities.
