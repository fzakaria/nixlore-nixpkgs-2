From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-cuda-nn,python3Packages.tiny-cuda-nn: init 1.6
Date: Fri, 17 Mar 2023 21:02:15 +0000
Message-ID: <218166.rc1140704336@nixpkgs.nixlore.dev>
In-Reply-To: <218166.patch.aacbb6d021d6@nixpkgs.nixlore.dev>
References: <218166@nixpkgs.nixlore.dev> <218166.patch.aacbb6d021d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218166#discussion_r1140704336
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix b/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix
> @@ -0,0 +1,153 @@
> [...]
> +, stdenv
> +, symlinkJoin
> +, which
> +}:
> +let
> +  inherit (lib) lists strings;
> +  # NOTE: If pythonSupport is false, we shouldn't use cudaPackages from torch.
> +  cudaPackages = if pythonSupport then python3Packages.torch.cudaPackages else pkgs.cudaPackages;

I think it's preferable to have `cudaPackages` as an argument.
One way to make it possible is to move `if ... then ... else ...` to `all-packages.nix`/`python-packages.nix`
