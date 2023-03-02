From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Thu, 02 Mar 2023 17:42:49 +0000
Message-ID: <218265.rc1123497739@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1119487327@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1119487327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123497739
X-GitHub-Login: SomeoneSerge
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

@ConnorBaker, only to reduce the size of `cudaFlags`

1. The way I've been debugging is I ran `nix eval .#cudaPackages.cudaFlags` and `nix eval --impure --expr 'with (import ./. { }); cudaPackages.cudaFlags.formatCapabilities { cudaCapabilities = ["7.5" "8.6"]; }'`. The latter was convenient because it was small
2. `cudaPackages` already contains a bunch of non-package attributes, e.g. `cudaVersion`

I don't mind the way things are now, though
