From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.torch-bin: correct meta.platforms
Date: Sat, 11 Feb 2023 20:50:16 +0000
Message-ID: <215872.c1426874113@nixpkgs.nixlore.dev>
In-Reply-To: <215872@nixpkgs.nixlore.dev>
References: <215872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215872#issuecomment-1426874113
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it seems like we have do add `or null` or something but then we get
```
$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build -A python310.pkgs.torch-bin --system aarch64-linux
error: value is null while a set was expected

       at pkgs/development/python-modules/torch/bin.nix:33:9:

           32|
           33|   src = fetchurl srcs."${stdenv.system}-${pyVerNoDot}" or null;
             |         ^
           34|
```
So maybe just leave the `throw`?
