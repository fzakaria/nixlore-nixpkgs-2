From: "scoates" <scoates@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-lambda-builders: 0.8.0 -> 0.9.0; aws-sam-cli: 0.44.0 -> 1.0.0rc1
Date: Mon, 29 Jun 2020 01:00:10 +0000
Message-ID: <90584.c650849992@nixpkgs.nixlore.dev>
In-Reply-To: <90584@nixpkgs.nixlore.dev>
References: <90584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90584#issuecomment-650849992
X-GitHub-Login: scoates
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full disclosure: I'm not very good at this. (-:

@grahamc called me out because I'd touched this package before. I updated my local to upstream master, cherry picked your commit over top of it and did `nix-build -A aws-sam-cli`, and ended up in this error:
```
…
/private/var/folders/tf/z8cw3b514bs2sgsm7vphdmmc0000gn/T/nix-build-python3.8-boto3-1.14.3.drv-0/boto3-1.14.3/dist /private/var/folders/tf/z8cw3b514bs2sgsm7vphdmmc0000gn/T/nix-build-python3.8-boto3-1.14.3.drv-0/boto3-1.14.3
Processing ./boto3-1.14.3-py2.py3-none-any.whl
Requirement already satisfied: s3transfer<0.4.0,>=0.3.0 in /System/Volumes/Data/nix/store/y1yjf5rdnds9ak8yhmp2f7xrqmksxd3c-python3.8-s3transfer-0.3.3/lib/python3.8/site-packages (from boto3==1.14.3) (0.3.3)
ERROR: Could not find a version that satisfies the requirement botocore<1.18.0,>=1.17.3 (from boto3==1.14.3) (from versions: none)
ERROR: No matching distribution found for botocore<1.18.0,>=1.17.3 (from boto3==1.14.3)
builder for '/nix/store/anhiwk8fbcjzx1q4wva1asxm64s13mar-python3.8-boto3-1.14.3.drv' failed with exit code 1
cannot build derivation '/nix/store/bnnvgjg95j1zi9cxjfj8z276zw73k341-python3.8-aws-sam-translator-1.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wd79k27vkidnngdqgcrwr2574ckl1s83-python3.8-serverlessrepo-0.1.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/834gplpfnk6lrkl8258cm9zhaqb8yj55-aws-sam-cli-0.52.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/834gplpfnk6lrkl8258cm9zhaqb8yj55-aws-sam-cli-0.52.0.drv' failed
```
Was hoping to say something more like "I don't know what I'm doing, but it builds and runs for me; ship it!" (-:

Looks like [botocore is at 1.17.3](https://github.com/NixOS/nixpkgs/blob/58d569d0b49ce0596715b65c51559085d3816ea7/pkgs/development/python-modules/botocore/default.nix) right now…
