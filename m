From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Wed, 31 May 2023 10:20:37 +0000
Message-ID: <233581.rc1211478858@nixpkgs.nixlore.dev>
In-Reply-To: <233581.rc1211392660@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev> <233581.rc1211392660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#discussion_r1211478858
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/hooks/mark-for-cudatoolkit-root-hook.sh b/pkgs/development/compilers/cudatoolkit/hooks/mark-for-cudatoolkit-root-hook.sh
> @@ -0,0 +1,10 @@
> +# shellcheck shell=bash
> +
> +markForCUDAToolkit_ROOT() {
> +    for outputIndex in "${!outputs[@]}"; do
> +        mkdir -p "${!outputs[$outputIndex]}/nix-support"
> +        touch "${!outputs[$outputIndex]}/nix-support/include-in-cudatoolkit-root"
> +    done

Looks like making it an array requires `structuredAttrs`...
