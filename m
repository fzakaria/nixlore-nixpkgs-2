From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Thu, 02 Mar 2023 16:42:19 +0000
Message-ID: <218265.rc1123405991@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1119468846@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1119468846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123405991
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
> @@ -102,38 +88,79 @@ let
> [...]
> +    # E.g. "8.6+PTX"
> +    forwardCapability = (lists.last cudaCapabilities) + "+PTX";
> +
> +    # capabilitiesAndForward :: List String
> +    # The list of supported CUDA architectures, including the forward compatibility architecture.
> +    # If forward compatibility is disabled, this will be the same as cudaCapabilities.
> +    # E.g. [ "7.5" "8.6" "8.6+PTX" ]
> +    capabilitiesAndForward = cudaCapabilities ++ lists.optionals enableForwardCompat [ forwardCapability ];

Sure, we can drop it. The more I think about `cudaFlags` and the way in which I was specifically trying to negotiate features with a package, the more I think I was doing something that should be handled elsewhere...
