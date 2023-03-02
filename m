From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Thu, 02 Mar 2023 17:03:26 +0000
Message-ID: <218265.rc1123438988@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1119487327@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1119487327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123438988
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
> @@ -102,38 +88,79 @@ let
> [...]
> +  inherit formatCapabilities;
> +
> +  # cudaArchNameToVersions :: String => String
> +  inherit cudaArchNameToVersions;
> +
> +  # cudaComputeCapabilityToName :: String => String
> +  inherit cudaComputeCapabilityToName;
> +} // formatCapabilities {

Interesting -- why move it up? I personally see these functions and attributes as being used exclusively in deriving the flags to provide to a package, and so I would keep grouped in `cudaFlags`.

What has your experience been like with them? What makes you feel like they should be rooted in `cudaPackages`?
