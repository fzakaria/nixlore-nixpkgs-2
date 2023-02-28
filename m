From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Tue, 28 Feb 2023 01:36:32 +0000
Message-ID: <218265.rc1119487327@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.ac64f07f9c8b@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.ac64f07f9c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1119487327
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

I'm thinking about actually moving this call over to `extension.nix`.
And moving the functions and name->capability maps one level up into `cudaPackages`

S.t. we'd have

- `cudaPackages.formatCapabilities :: List Capability -> { ... }`
- `cudaPackages.cudaArchNameToVersion :: String => String`
- ...
- `cudaPackages.cudaFlags.archNames`
- ...and maybe then we can rename the formatted `cudaCapabilities` `cudaPackages.cudaFlags.capabilities`
