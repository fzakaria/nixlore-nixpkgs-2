From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.11] python3Packages.torch, torch-bin: add patch for CVE-2022-45907
Date: Sat, 07 Jan 2023 10:27:03 +0000
Message-ID: <207621.rc1063987133@nixpkgs.nixlore.dev>
In-Reply-To: <207621.patch.fdf125db2a6d@nixpkgs.nixlore.dev>
References: <207621@nixpkgs.nixlore.dev> <207621.patch.fdf125db2a6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207621#discussion_r1063987133
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
> @@ -33,9 +36,42 @@ in buildPythonPackage {
> [...]
> +      # python file provided as source in the wheel, so
> +      # we can patch it despite this nominally being a
> +      # binary package
> +      includes = [ "torch/jit/annotations.py" ];
> +      sha256 = "sha256-KpLeuyF06hSeFeTncoYStIWsB8qv1b1X/ntPR59Xr1g=";
> +    })
> +  ];
> +  # extract wheel, run normal patch phase, repack wheel.

Nice trick
