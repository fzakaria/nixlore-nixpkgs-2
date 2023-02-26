From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision: fix #217878; migrate to cudaPackages
Date: Sun, 26 Feb 2023 17:45:40 +0000
Message-ID: <218035.rc1118125428@nixpkgs.nixlore.dev>
In-Reply-To: <218035.patch.ed00c38e0a48@nixpkgs.nixlore.dev>
References: <218035@nixpkgs.nixlore.dev> <218035.patch.ed00c38e0a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218035#discussion_r1118125428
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

Outside the scope of PR, but maybe we could move this to the argument list, kind of:
```diff
, which
- }:
+ gpuTargetString ? torch.gpuTargetString
+ }:

let
-  inherit (torch) cudaPackages gpuTargetString;
+  inherit (torch) cudaPackages;
```

This came up just now during testing: I wanted to re-build `torchvision` without rebuilding `torch`
