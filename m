From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Sat, 16 Apr 2022 04:49:35 +0000
Message-ID: <168748.rc851585676@nixpkgs.nixlore.dev>
In-Reply-To: <168748.rc851566453@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.rc851566453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851585676
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -17,44 +22,48 @@
> [...]
> +  inherit (cudatoolkit) cc;
> +
>    majorMinorPatch = version: lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version));
>    version = majorMinorPatch fullVersion;
> -in stdenv.mkDerivation {
> -  name = "cudatoolkit-${cudatoolkit.majorVersion}-cudnn-${version}";
> +
> +  useRedist = libcublas != null;

You probably mean moving (possibly `null`) `libcublas` to `buildInputs`, but the intention here is _not to include `cudatoolkit`_ (which explicitly is not redistributable) for cuda>11 where we have the `redist` packages. Thus "`useRedist`"
