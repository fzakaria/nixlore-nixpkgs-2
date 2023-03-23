From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 23 Mar 2023 18:04:16 +0000
Message-ID: <222273.rc1146614998@nixpkgs.nixlore.dev>
In-Reply-To: <222273.rc1146523575@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.rc1146523575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1146614998
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -49,9 +55,7 @@ let
>    inherit (cudaPackages) cudatoolkit cudaFlags cudnn nccl;
>  in
>  
> -# assert that everything needed for cuda is present and that the correct cuda versions are used
> -assert !cudaSupport || (let majorIs = lib.versions.major cudatoolkit.version;
> -                        in majorIs == "9" || majorIs == "10" || majorIs == "11");
> +assert cudaSupport -> (cudaPackages.cudaMajorVersion == "11");

I didn't actually check whether they support cuda 12. The release notes do mention that "the minimum version is 11". So I'm basically just refactoring `!... || (...)` into `... -> ...`, and then I'm removing the explicitly unsupported versions.

I'll have a look though
