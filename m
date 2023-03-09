From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision: fix #217878; migrate to cudaPackages
Date: Thu, 09 Mar 2023 15:35:00 +0000
Message-ID: <218035.rc1131212257@nixpkgs.nixlore.dev>
In-Reply-To: <218035.rc1118125029@nixpkgs.nixlore.dev>
References: <218035@nixpkgs.nixlore.dev> <218035.rc1118125029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218035#discussion_r1131212257
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
> @@ -1,30 +1,41 @@
> [...]
> -  inherit (torch.cudaPackages) cudatoolkit cudnn;
> +  inherit (torch) cudaPackages gpuTargetString;
> +  inherit (cudaPackages) cudatoolkit cudaFlags cudaVersion;
>  
> -  cudatoolkit_joined = symlinkJoin {
> -    name = "${cudatoolkit.name}-unsplit";
> -    paths = [ cudatoolkit.out cudatoolkit.lib ];
> +  cuda-redist = symlinkJoin {

I don't know how I missed the difference between `nativeBuildInputs` and `buildInputs` previously -- what you said makes sense so I'll do that!
