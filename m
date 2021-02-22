From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: add compute capabilities for CUDA 11
Date: Mon, 22 Feb 2021 01:01:37 +0000
Message-ID: <113207.rc579898094@nixpkgs.nixlore.dev>
In-Reply-To: <113207.patch.6038b56de8a8@nixpkgs.nixlore.dev>
References: <113207@nixpkgs.nixlore.dev> <113207.patch.6038b56de8a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113207#discussion_r579898094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -74,27 +74,35 @@ let
> [...]
> +      "7.0+PTX"  # I am getting a "undefined architecture compute_75" on cuda 9
> +                 # which leads me to believe this is the final cuda-9-compatible architecture.
> +    ];
> +
> +    cuda10 = [
> +      "7.5"
> +      "7.5+PTX"  # < most recent architecture as of cudatoolkit_10_0 and pytorch-1.2.0
> +    ] ++ cuda9;

```suggestion
    cuda10 = cuda9 ++ [
      "7.5"
      "7.5+PTX"  # < most recent architecture as of cudatoolkit_10_0 and pytorch-1.2.0
    ];
```
