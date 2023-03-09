From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision: fix #217878; migrate to cudaPackages
Date: Thu, 09 Mar 2023 19:25:55 +0000
Message-ID: <218035.rc1131496930@nixpkgs.nixlore.dev>
In-Reply-To: <218035.rc1118125428@nixpkgs.nixlore.dev>
References: <218035@nixpkgs.nixlore.dev> <218035.rc1118125428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218035#discussion_r1131496930
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
> @@ -1,30 +1,41 @@
> [...]
> +, torch
> +, which
>  }:
>  
>  let
> -  inherit (torch) gpuTargetString;
> -  inherit (torch.cudaPackages) cudatoolkit cudnn;
> +  inherit (torch) cudaPackages gpuTargetString;

See https://github.com/NixOS/nixpkgs/issues/220377
