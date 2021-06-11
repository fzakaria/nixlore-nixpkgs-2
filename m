From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clash between awscli2 and aws-sam-cli's botocore
Date: Fri, 11 Jun 2021 01:52:25 +0000
Message-ID: <108516.c859202322@nixpkgs.nixlore.dev>
In-Reply-To: <108516@nixpkgs.nixlore.dev>
References: <108516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108516#issuecomment-859202322
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same issue :(
```
⋊> nix-shell -I nixpkgs=https://github.com/nixos/nixpkgs/archive/e14843556cb4ed2286c6752a32abf85beec0e19c.tar.gz -p python39 python39Packages.boto3 awscli2 --run "aws --version"
aws-cli/2.2.4 Python/3.8.9 Darwin/20.5.0 source/x86_64 prompt/off
⋊> nix-shell -I nixpkgs=https://github.com/nixos/nixpkgs/archive/e14843556cb4ed2286c6752a32abf85beec0e19c.tar.gz -p awscli2 python39 python39Packages.boto3 --run "aws --version"

cannot import name 'SSOTokenFetcher' from 'botocore.utils' (/nix/store/w2vpzhgiam1jh5r73z15m34gjhf0m1z7-python3.9-botocore-1.20.52/lib/python3.9/site-packages/botocore/utils.py)
```

nix-info:
```
⋊> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.5.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(peter.romfeld): `"nixpkgs-21.11pre292293.84aa23742f6"`
 - nixpkgs: `/Users/peter.romfeld/.nix-defexpr/channels/nixpkgs`
```
