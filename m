From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert GHC pyopenssl workarounds
Date: Wed, 29 Jun 2022 07:48:54 +0000
Message-ID: <179506.c1169648659@nixpkgs.nixlore.dev>
In-Reply-To: <179506@nixpkgs.nixlore.dev>
References: <179506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179506#issuecomment-1169648659
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ~This needs to wait until master is merged into staging~ Maybe this happened while doing the PR? I am surprised it works now.

I don't understand. What do you mean?

These commits can be reverted when ghc evaluates and builds on aarch64-darwin with a normal `sphinx` build.

```
$ gh pr checkout 179506
[...]

$ nix-instantiate -A ghc --argstr system aarch64-darwin
error: Package ‘python3.10-pyopenssl-22.0.0’ in /home/user/h/nixpkgs/pkgs/development/python-modules/pyopenssl/default.nix:73 is marked as broken, refusing to evaluate.

[...]
```
