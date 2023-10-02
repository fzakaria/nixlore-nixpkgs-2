From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torchaudio: fix the cuda build
Date: Mon, 02 Oct 2023 11:49:55 +0000
Message-ID: <258563.rc1342588679@nixpkgs.nixlore.dev>
In-Reply-To: <258563.patch.7e0b4a80205a@nixpkgs.nixlore.dev>
References: <258563@nixpkgs.nixlore.dev> <258563.patch.7e0b4a80205a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258563#discussion_r1342588679
X-GitHub-Login: SomeoneSerge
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

@ConnorBaker objections?
