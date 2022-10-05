From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wandb: relax protobuf version
Date: Wed, 05 Oct 2022 07:52:37 +0000
Message-ID: <194351.c1268077951@nixpkgs.nixlore.dev>
In-Reply-To: <194351@nixpkgs.nixlore.dev>
References: <194351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194351#issuecomment-1268077951
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wandb/wandb/pull/3709 is the explaination of `protobuf>=3.12.0,<4.0dev` constraint.

`python3Packages.protobuf` is 3.21.6 on NixPkgs master, so it should work without the version relax, but for some reason without this patch it does not build:
```
[...]
Requirement already satisfied: setproctitle in /nix/store/ww5blazzb55wgji9hqldr2y0dhqmv6j0-python3.10-setproctitle-1.3.2/lib/python3.10/site-packages (from wandb==0.12.21) (1.3.2)
Requirement already satisfied: sentry-sdk>=1.0.0 in /nix/store/crswsrax5q2mxfbpi5c40ip8hgsfv2vj-python3.10-sentry-sdk-1.9.9/lib/python3.10/site-packages (from wandb==0.12.21) (1.9.9)
ERROR: Could not find a version that satisfies the requirement protobuf<4.0dev,>=3.12.0 (from wandb) (from versions: none)
ERROR: No matching distribution found for protobuf<4.0dev,>=3.12.0
```
This is definitely strange. If it is neccessary I can add a comment before the version relax to explain this.

*edit: "We made some changes in Python language support in Protocol Buffers. Version 4.21.0 is a new major version, following 3.20.1." from https://developers.google.com/protocol-buffers/docs/news/2022-05-06#python-updates. Maybe 3.21 is more recent than 4.0dev, strange?*
