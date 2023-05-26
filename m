From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: show informative error when targeting unsupported capability
Date: Fri, 26 May 2023 00:07:39 +0000
Message-ID: <234097.rc1206102493@nixpkgs.nixlore.dev>
In-Reply-To: <234097.patch.02492d7a86e7@nixpkgs.nixlore.dev>
References: <234097@nixpkgs.nixlore.dev> <234097.patch.02492d7a86e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234097#discussion_r1206102493
X-GitHub-Login: samuela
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

Since this depends on `defaultCapabilities`, can we move it to be after `defaultCapabailties`'s definition? I know that it runs fine without it, but IMHO it's more intuitive to keep definitions in topo-sorted order.
