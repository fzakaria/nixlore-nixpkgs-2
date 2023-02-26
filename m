From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision: fix #217878; migrate to cudaPackages
Date: Sun, 26 Feb 2023 17:57:52 +0000
Message-ID: <218035.rc1118126938@nixpkgs.nixlore.dev>
In-Reply-To: <218035.rc1118125428@nixpkgs.nixlore.dev>
References: <218035@nixpkgs.nixlore.dev> <218035.rc1118125428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218035#discussion_r1118126938
X-GitHub-Login: SomeoneSerge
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

From a brief look at the updated cuda section in the manual, it would be logical to take `cudaCapabilities` as an argument, rather than the compiled string. And to expose that in `python3Packages.torch` via `passthru`

...which gets even further beyond the scope, so let's skip it
