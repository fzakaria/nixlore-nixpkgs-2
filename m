From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: use libcublas if available
Date: Sat, 16 Apr 2022 05:58:12 +0000
Message-ID: <168755.rc851590949@nixpkgs.nixlore.dev>
In-Reply-To: <168755.rc851499283@nixpkgs.nixlore.dev>
References: <168755@nixpkgs.nixlore.dev> <168755.rc851499283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168755#discussion_r851590949
X-GitHub-Login: FRidh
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

> @FRidh is there a reason that we don't have redist packages for CUDA 11.0-11.3 as well as 11.4-11.6?

there are unfortunately only manifest files for 11.4 to 11.6

> Can we move this boolean flag to the top-level? We shouldn't introduce more ? null bug-hiding traps.

@SuperSandro2000 could you stop this nonsense. There is nothing wrong with adding `? null` if you handle it. This boolean isn't an option, and is only there because this function is called for several versions, and for older versions the required attribute *does not exist*.
