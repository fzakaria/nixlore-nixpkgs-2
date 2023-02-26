From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision: fix #217878; migrate to cudaPackages
Date: Sun, 26 Feb 2023 17:42:20 +0000
Message-ID: <218035.rc1118125029@nixpkgs.nixlore.dev>
In-Reply-To: <218035.patch.ed00c38e0a48@nixpkgs.nixlore.dev>
References: <218035@nixpkgs.nixlore.dev> <218035.patch.ed00c38e0a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218035#discussion_r1118125029
X-GitHub-Login: SomeoneSerge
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

I just tried building this without `symlinkJoin` and it seems to work: we can just move `cuda_nvcc` over to `nativeBuildInputs` and the rest to `buildInputs`. This way if some of these libraries isn't actually used it won't end up in the final closure
