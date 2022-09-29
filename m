From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.nixos.runTest: Return the test itself
Date: Thu, 29 Sep 2022 07:27:34 +0000
Message-ID: <193361.c1261876957@nixpkgs.nixlore.dev>
In-Reply-To: <193361@nixpkgs.nixlore.dev>
References: <193361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193361#issuecomment-1261876957
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth: many tests won't evaluate, blocking evaluation of `unstable-small`.  I bisected to this commit.  Simple test:
```
$ nix build -f nixos/release-small.nix nixos.tests.proxy.x86_64-linux --dry-run
error: attribute 'x86_64-linux' in selection path 'nixos.tests.proxy.x86_64-linux' not found
```
