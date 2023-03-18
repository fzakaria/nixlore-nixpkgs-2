From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Sat, 18 Mar 2023 21:08:56 +0000
Message-ID: <219815.rc1141160585@nixpkgs.nixlore.dev>
In-Reply-To: <219815.patch.53feaedd8b56@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.patch.53feaedd8b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1141160585
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,92 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, pytest
> +, pythonOlder
> +, cudaSupport ? false
> +, cudatoolkit

Not that I'd consider this a blocker for this PR, but for future work consider using `cudaPackages` over `cudatoolkit`. `cudaPackages` uses redistributables from NVIDIA and allows for much smaller closures because you choose which libraries you need. It also makes it easier to maintain because we then have greater visibility into what the package is using.

For an example, take a look at https://github.com/NixOS/nixpkgs/blob/7f194c741b122171494cb8852020310fa57a2944/pkgs/development/python-modules/torchvision/default.nix#L17-L40.

I break the dependencies into those needed only at build time, run time, or both (common). Unfortunately, because most packages expect all the CUDA libraries to be in a single directly, we need to use `symlinkJoin` to group them together.

Also, make sure you're specifying the right C/C++ compilers if you're building with CUDA support, like here: https://github.com/NixOS/nixpkgs/pull/218265. (Torchvision doesn't yet do that; I've got an open issue here: https://github.com/NixOS/nixpkgs/issues/221898.)

The compiler provided by `stdenv` isn't necessarily supported by NVCC, and it's possible to get odd symbol errors during linking if the other derivations were built with a different compiler or language standard. That's why it's important to use `backendStdenv.cc`.

Torchvision and Torch will probably have other things you might want to look at. If you have any questions, don't hesitate to reach out to me or the other CUDA maintainers on Matrix: https://matrix.to/#/#cuda:nixos.org.
