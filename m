From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: show informative error when targeting unsupported capability
Date: Fri, 26 May 2023 00:08:50 +0000
Message-ID: <234097.rc1206102929@nixpkgs.nixlore.dev>
In-Reply-To: <234097.rc1206102493@nixpkgs.nixlore.dev>
References: <234097@nixpkgs.nixlore.dev> <234097.rc1206102493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234097#discussion_r1206102929
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
> @@ -60,6 +60,12 @@ let
> [...]
>    supportedCapabilities = lists.map (gpu: gpu.computeCapability) supportedGpus;
>  
> +  # unsupportedCapabilities :: List Capability
> +  unsupportedCapabilities =
> +    lists.filter
> +    (computeCapability: !lists.elem computeCapability supportedCapabilities)
> +    (config.cudaCapabilities or defaultCapabilities);
> +

Will do!
