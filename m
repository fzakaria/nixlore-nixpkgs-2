From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 19:15:32 +0000
Message-ID: <235024.rc1267202201@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1266071285@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1266071285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1267202201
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

I was able to get this working for cudaPackages_11 and cudaPackages_12. Sadly, cudaPackages_10 does not have redist packages broken out at this level, it seems. I've made the dependencies granular for 11 and 12, and left 10 as `cudatoolkit`.
