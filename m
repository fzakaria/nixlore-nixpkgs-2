From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Tue, 21 Mar 2023 08:12:29 +0000
Message-ID: <219815.rc1143009747@nixpkgs.nixlore.dev>
In-Reply-To: <219815.rc1139620893@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.rc1139620893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1143009747
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "open-mmlab";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-EVu6D6rTeebTKFCMNIbgQpvBS52TKk3vy2ReReJ9VQE=";
> +  };
> +
> +  torch-deps = if cudaSupport then [ torch-bin torchvision-bin ] else [ torch torchvision ];

I might use torch torch vision, and let the user overwrite it in a flake file.
