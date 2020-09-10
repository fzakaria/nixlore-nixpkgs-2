From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tensorflow: update to 2.3.0
Date: Thu, 10 Sep 2020 12:55:47 +0000
Message-ID: <95824.c690266570@nixpkgs.nixlore.dev>
In-Reply-To: <95824@nixpkgs.nixlore.dev>
References: <95824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95824#issuecomment-690266570
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea could be helpful here.

Overriding should still be possible (didn't test it though), but you have to override `cudatoolkit`, `cudnn`, and `nccl`. Something like:

```nix
tensorflow_2.override {
    cudatoolkit = pkgs.cudatoolkit_10_1;
    cudnn = pkgs.cudnn_cudatoolkit_10_1;
    nccl = pkgs.nccl_cudatoolkit_10;
}
```
