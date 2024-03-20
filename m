From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: ssm-agent installed by default on Amazon Images
Date: Wed, 20 Mar 2024 21:48:47 +0000
Message-ID: <222637.c2010700342@nixpkgs.nixlore.dev>
In-Reply-To: <222637@nixpkgs.nixlore.dev>
References: <222637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222637#issuecomment-2010700342
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp, agree. AWSTOE downloads and executes arbitrary binaries, which have to be patched for Nix (or having some sort of [`nix-ld`](https://github.com/Mic92/nix-ld/) onboard).

And generally yes, builders like AWSTOE really contradict with what Nix can do more powerfully.

---

Influenced by your advice to use another method, I've come up with an EC2 `user_data` bash script, which brings `flake.nix`, `flake.lock`, etc. via bash heredoc (i.e. `EOF` stuff) and runs `nixos-rebuild` in the end. For offline environment `--option substituters "s3://BUCKET_NAME?region=REGION&trusted=true"` is used. Binary cache gets built as an S3 asset (with [LocalBundling](https://docs.aws.amazon.com/cdk/api/v2/python/aws_cdk/ILocalBundling.html#aws_cdk.ILocalBundling) where `nix build` is called) and deployed to S3 bucket using [BucketDeployment](https://docs.aws.amazon.com/cdk/api/v2/python/aws_cdk.aws_s3_deployment/BucketDeployment.html). Fully orchestrated with AWS CDK. So, EC2 instance gets updated in-place. It works.
