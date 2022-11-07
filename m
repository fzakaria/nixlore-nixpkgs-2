From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvtop: 2.0.4 -> 3.0.1
Date: Mon, 07 Nov 2022 13:51:57 +0000
Message-ID: <199894.rc1015448195@nixpkgs.nixlore.dev>
In-Reply-To: <199894.rc1015400024@nixpkgs.nixlore.dev>
References: <199894@nixpkgs.nixlore.dev> <199894.rc1015400024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199894#discussion_r1015448195
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21461,9 +21461,9 @@ with pkgs;
>  
>    nvitop = callPackage ../tools/system/nvitop { };
>  
> -  nvtop = callPackage ../tools/system/nvtop { };
> -  nvtop-nvidia = callPackage ../tools/system/nvtop { amd = false; };
> -  nvtop-amd = callPackage ../tools/system/nvtop { nvidia = false; };
> +  nvtop = callPackage ../tools/system/nvtop { cudaSupport = config.cudaSupport or true; };
> +  nvtop-cuda = nvtop.override { cudaSupport = true; };

IMHO, a release note entry isn't needed if aliases.nix is used. We should strive for automation and only add to release notes when there is no other way.
