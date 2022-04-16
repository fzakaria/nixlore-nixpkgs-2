From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: use libcublas if available
Date: Sat, 16 Apr 2022 20:26:10 +0000
Message-ID: <168755.rc851667856@nixpkgs.nixlore.dev>
In-Reply-To: <168755.rc851499283@nixpkgs.nixlore.dev>
References: <168755@nixpkgs.nixlore.dev> <168755.rc851499283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168755#discussion_r851667856
X-GitHub-Login: SuperSandro2000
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

> There is nothing wrong with adding ? null if you handle it.

It is playing with fire. It is very easy to get things wrong and don't even notice it.
