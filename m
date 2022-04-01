From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytorchWithCuda: consistent cuda
Date: Fri, 01 Apr 2022 02:11:04 +0000
Message-ID: <166734.c1085332916@nixpkgs.nixlore.dev>
In-Reply-To: <166734@nixpkgs.nixlore.dev>
References: <166734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166734#issuecomment-1085332916
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just about to submit a PR with
```nix
  pytorch = callPackage ../development/python-modules/pytorch {
    cudaSupport = pkgs.config.cudaSupport or false;

    # TODO: next time pytorch is updated (to 1.11.0, currently in staging as of
    # 2022-03-31), make the following changes:

    # -> cudatoolk_11
    cudatoolkit = pkgs.cudatoolkit_10;

    # -> cudnn_8_3_cudatoolkit_11
    cudnn = pkgs.cudnn_8_1_cudatoolkit_10;

    # -> cutensor_cudatoolkit_11 (cutensor is a new dependency in v1.11.0)
    # cutensor = pkgs.cutensor_cudatoolkit_11;

    # -> setting a custom magma should be unnecessary with v1.11.0
    magma = pkgs.magma.override { cudatoolkit = pkgs.cudatoolkit_10; };

    # -> nccl_cudatoolkit_11
    nccl = pkgs.nccl.override { cudatoolkit = pkgs.cudatoolkit_10; };
  };
```
which also builds successfully and has the advantage of only relying on a single cudatoolkit version. I'm happy to merge either solution as this will all be obviated once `staging` gets merged into `master`.
