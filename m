From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Wed, 19 Jul 2023 03:30:19 +0000
Message-ID: <235024.rc1267500326@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1266071285@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1266071285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1267500326
X-GitHub-Login: de11n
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

I should point out that the result of my work is clearly much less clean than the previous solution because DCGM's CMake assumes all headers in the same tree structure, but if `cudatoolkit` is eventually being deprecated, then it might be worth the added complexity.
