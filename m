From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix #220357; use -Xfatbin=-compress-all; prune default cudaCapabilities
Date: Sat, 11 Mar 2023 03:54:43 +0000
Message-ID: <220402.rc1133025811@nixpkgs.nixlore.dev>
In-Reply-To: <220402.rc1133008916@nixpkgs.nixlore.dev>
References: <220402@nixpkgs.nixlore.dev> <220402.rc1133008916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220402#discussion_r1133025811
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
> @@ -8,7 +8,8 @@
>  #   archName: String, # e.g., "Hopper"
>  #   computeCapability: String, # e.g., "9.0"
>  #   minCudaVersion: String, # e.g., "11.8"
> -#   maxCudaVersion: String, # e.g., "12.0"
> +#   dontDefaultAfter: null | String, # e.g., null

You're correct, they're inclusive. I'll add some comments in `gpus.nix` which better describe them!
