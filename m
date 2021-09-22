From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit_11_{3,4}: init at 11.{3,4}.1
Date: Wed, 22 Sep 2021 00:36:33 +0000
Message-ID: <136655.rc713509929@nixpkgs.nixlore.dev>
In-Reply-To: <136655.patch.512b0ffc64e9@nixpkgs.nixlore.dev>
References: <136655@nixpkgs.nixlore.dev> <136655.patch.512b0ffc64e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136655#discussion_r713509929
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cutensor/default.nix b/pkgs/development/libraries/science/math/cutensor/default.nix
> @@ -33,5 +33,13 @@ rec {
> [...]
> +    cudatoolkit = cudatoolkit_11_3;
> +  };
> +
> +  cutensor_cudatoolkit_11_4 = cutensor_cudatoolkit_11_0.override {
> +    cudatoolkit = cudatoolkit_11_4;
> +  };
> +
> +  cutensor_cudatoolkit_11 = cutensor_cudatoolkit_11_4;

```suggestion
  cutensor_cudatoolkit_11 = cutensor_cudatoolkit_11_2;
```
I just discovered that this would bloat the closure of referrers which also use cudnn_cudatoolkit_11, such as cupy.
Let's plan on a big flag day bump for cudnn/cutensor/cudatoolkit -> 11.4.
Exception being the samples, which I think are fine to bump here since nothing depends on them.
