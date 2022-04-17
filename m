From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Sun, 17 Apr 2022 09:36:56 +0000
Message-ID: <168748.rc851729870@nixpkgs.nixlore.dev>
In-Reply-To: <168748.patch.3e3e1e26b144@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.patch.3e3e1e26b144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851729870
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -17,44 +23,53 @@
> [...]
> +  inherit (cudatoolkit) cc;
> +
>    majorMinorPatch = version: lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version));
>    version = majorMinorPatch fullVersion;
> -in stdenv.mkDerivation {
> -  name = "cudatoolkit-${cudatoolkit.majorVersion}-cudnn-${version}";
>  
> +  cudatoolkit_root =

May seem redundant, but the idea is to repeat a pattern used elsewhere anyway, e.g. in pytorch. The pattern being: that packages use cuda as a "toolchain" with chosen hosts and targets, and we decide in the derivation which modules to include in the toolchain. Runfile being a maybe-non-redist throw-all-in toolchain.

Higher-level goal: I want people like Sandro (maintainers but out of narrow cuda context) not to get confused when just skimming through changes
