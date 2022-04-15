From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: use libcublas if available
Date: Fri, 15 Apr 2022 20:22:06 +0000
Message-ID: <168755.rc851499283@nixpkgs.nixlore.dev>
In-Reply-To: <168755.patch.163a1ddcd21d@nixpkgs.nixlore.dev>
References: <168755@nixpkgs.nixlore.dev> <168755.patch.163a1ddcd21d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168755#discussion_r851499283
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -25,6 +28,8 @@ assert (hash != null) || (sha256 != null);
>  let
>    majorMinorPatch = version: lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version));
>    version = majorMinorPatch fullVersion;
> +  # Use libcublas if available
> +  withoutCudaToolkit = libcublas != null;

What's the reason to have a version with libcublas and another without? Is it purely for backwards compatibility with derivations still based on cudatoolkit?
