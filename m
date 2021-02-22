From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: add compute capabilities for CUDA 11
Date: Mon, 22 Feb 2021 01:01:46 +0000
Message-ID: <113207.rc579898114@nixpkgs.nixlore.dev>
In-Reply-To: <113207.patch.6038b56de8a8@nixpkgs.nixlore.dev>
References: <113207@nixpkgs.nixlore.dev> <113207.patch.6038b56de8a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113207#discussion_r579898114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -74,27 +74,35 @@ let
> [...]
> +    ] ++ cuda9;
> +
> +    cuda11 = [
> +      "8.0"
> +      "8.0+PTX"  # < CUDA toolkit 11.0
> +      "8.6"
> +      "8.6+PTX"  # < CUDA toolkit 11.1
> +    ] ++ cuda10;

```suggestion
    cuda11 = cuda10 ++ [
      "8.0"
      "8.0+PTX"  # < CUDA toolkit 11.0
      "8.6"
      "8.6+PTX"  # < CUDA toolkit 11.1
    ];
```
