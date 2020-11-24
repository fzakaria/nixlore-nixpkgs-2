From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ec2-amis: 2020-11-23 update
Date: Tue, 24 Nov 2020 10:53:04 +0000
Message-ID: <104740.c732820378@nixpkgs.nixlore.dev>
In-Reply-To: <104740@nixpkgs.nixlore.dev>
References: <104740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104740#issuecomment-732820378
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note this PR adds AMIs which support IMDSv2-only deployments.

I wonder how to best extend this data structure to include aarch64 AMIs? Here are some:

```
  "eu-west-1.aarch64-linux": "ami-00a02608ff45ff8f9",
  "eu-west-2.aarch64-linux": "ami-0e991d0f8dca21e20",
  "eu-west-3.aarch64-linux": "ami-0d18eec4dc48c6f3b",
  "eu-central-1.aarch64-linux": "ami-01691f25d08f48c9e",
  "eu-north-1.aarch64-linux": "ami-09bb5aabe567ec6f4",
  "us-east-1.aarch64-linux": "ami-0504bd006f9eaae42",
  "us-east-2.aarch64-linux": "ami-00f0f8f2ab2d695ad",
  "us-west-1.aarch64-linux": "ami-02d147d2cb992f878",
  "us-west-2.aarch64-linux": "ami-07f40006cf4d4820e",
  "ca-central-1.aarch64-linux": "ami-0e5f563919a987894",
  "ap-southeast-1.aarch64-linux": "ami-083e35d1acecae5c1",
  "ap-southeast-2.aarch64-linux": "ami-052cdc008b245b067",
  "ap-northeast-1.aarch64-linux": "ami-05e137f373bd72c0c",
  "ap-northeast-2.aarch64-linux": "ami-020791fe4c32f851a",
  "ap-south-1.aarch64-linux": "ami-0285bb96a0f2c3955",
  "ap-east-1.aarch64-linux": "ami-0d61fd8aff0c94314",
  "sa-east-1.aarch64-linux": "ami-0a55ab650c32be058"
```

maybe it could look like this:

```nix
{
  "20.09".eu-west-1.x86_64.hvm-ebs = "ami-0057cb7d614329fa2";
  "20.09".eu-west-1.hvm-ebs = "ami-0057cb7d614329fa2"; # backwards compatibility
  "20.09".eu-west-2.x86_64.hvm-ebs = "ami-0d46f16e0bb0ec8fd";
  "20.09".eu-west-2.hvm-ebs = "ami-0d46f16e0bb0ec8fd"; # backwards compatibility
  "20.09".eu-west-3.x86_64.hvm-ebs = "ami-0e8985c3ea42f87fe";
  "20.09".eu-west-3.hvm-ebs = "ami-0e8985c3ea42f87fe";  # backwards compatibility
  "20.09".eu-west-1.arm64.hvm-ebs = "ami-00a02608ff45ff8f9";
  "20.09".eu-west-2.arm64.hvm-ebs = "ami-0e991d0f8dca21e20";
  "20.09".eu-west-3.arm64.hvm-ebs = "ami-0d18eec4dc48c6f3b";
}
```

_edited several times to make it actually what I meant_
