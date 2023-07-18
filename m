From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 02:35:39 +0000
Message-ID: <235024.rc1266118251@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1266071285@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1266071285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1266118251
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +      version = "11";
> +      toolkit = cudaPackages_11_8.cudatoolkit;
> +    }
> +    {
> +      version = "12";
> +      toolkit = cudaPackages_12.cudatoolkit;
> +    }
> +  ];

https://github.com/NVIDIA/DCGM/blob/7e1012302679e4bb7496483b32dcffb56e528c92/dcgmbuild/scripts/0080_cuda.sh#L24-L39

indicates what redist packages you're looking for. you can find the whole list of nix packages available with some tab completion-fu: `nix-build -A cudaPackages.<TAB>`

then it's just a matter of picking the ones you need. you can check https://github.com/NixOS/nixpkgs/pull/217410 for an example migration `cudatoolkit -> redist packages`
