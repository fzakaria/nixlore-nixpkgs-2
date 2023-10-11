From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torchaudio: fix the cuda build
Date: Wed, 11 Oct 2023 04:41:44 +0000
Message-ID: <258563.rc1354059956@nixpkgs.nixlore.dev>
In-Reply-To: <258563.rc1342588679@nixpkgs.nixlore.dev>
References: <258563@nixpkgs.nixlore.dev> <258563.rc1342588679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258563#discussion_r1354059956
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -436,11 +436,7 @@ in buildPythonPackage rec {
> [...]
>      # To help debug when a package is broken due to CUDA support
>      inherit brokenConditions;
> -  } // lib.optionalAttrs cudaSupport {
> -    # NOTE: supportedCudaCapabilities isn't computed unless cudaSupport is true, so we can't use
> -    #   it in the passthru set above because a downstream package might try to access it even
> -    #   when cudaSupport is false. Better to have it missing than null or an empty list by default.
> -    cudaCapabilities = supportedCudaCapabilities;
> +    cudaCapabilities = if cudaSupport then supportedCudaCapabilities else [ ];

Eh, no objections here -- in retrospect, perhaps it *is* better to have an empty list than for it to just be missing.

We don't have a common API or way of exposing which capabilities a derivation is built with. Maybe something to look into for the future?
