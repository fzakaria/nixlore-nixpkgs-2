From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: ssm-agent installed by default on Amazon Images
Date: Thu, 21 Mar 2024 10:55:27 +0000
Message-ID: <222637.c2011931823@nixpkgs.nixlore.dev>
In-Reply-To: <222637@nixpkgs.nixlore.dev>
References: <222637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222637#issuecomment-2011931823
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just pass in a nix store path so that the instance doesn't need to have access to GitHub go evaluate the flake

I bundle nixpkgs source nix store path required for flake evaluation with a number of packages needed for `nixos-rebuild` into binary cache, so that further invocations of `nixos-rebuild` over ssh work too for cases of quick emergency changes in-place (without outbound Internet access). However, I was considering your no-eval variant too, except considering `nix-store --export` & `nix-store --import` to pass a single file over S3 instead of a binary cache. Since, my each deployment contains only a single EC2 instance, there is no binary cache reuse benefit and deployment of a single-file CDK S3 [Asset](https://docs.aws.amazon.com/cdk/api/v2/python/aws_cdk.aws_s3_assets/Asset.html) would be quicker than CDK [BucketDeployment](https://docs.aws.amazon.com/cdk/api/v2/python/aws_cdk.aws_s3_deployment/BucketDeployment.html) (which [spawns additional Lambda for zip unpacking](https://medium.com/nerd-for-tech/aws-cdk-bucketdeployment-should-you-use-it-a4c040c64ac0) with [caveats](https://github.com/aws/aws-cdk/issues/7950)...). But I stumbled across 2 issues:
1. [`nix-store --export` cannot run inside a Nix derivation](https://github.com/NixOS/nix/issues/8261) (whereas `nix-store --dump` can, thus [possible to build binary caches](https://github.com/NixOS/nixpkgs/blob/66e2e75c671f9a674a28d340e59a0157efb6f905/pkgs/build-support/binary-cache/make-binary-cache.py) reproducibly by `nix build`)
2. currently, there is no AWS CLI binary (`awscli2` package) available in [amazon-init](https://github.com/NixOS/nixpkgs/blob/6af7e814afb3b62171eee1edc31989ee61528d25/nixos/modules/virtualisation/amazon-init.nix#L14), so no CDK upstream convenience like [aws_s3_download_command](https://docs.aws.amazon.com/cdk/api/v2/python/aws_cdk.aws_ec2/UserData.html#aws_cdk.aws_ec2.UserData.add_s3_download_command) in user_data

---

_I'm sorry for off-topics._
