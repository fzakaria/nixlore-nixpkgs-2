From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] agdaPackages.standard-library: 1.5 -> 1.6
Date: Thu, 22 Apr 2021 16:15:53 +0000
Message-ID: <120180.c824983403@nixpkgs.nixlore.dev>
In-Reply-To: <120180@nixpkgs.nixlore.dev>
References: <120180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120180#issuecomment-824983403
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran 
```
nix-build -E "with import ./. {}; agda.withPackages (p: builtins.filter (x: x ? isAgdaDerivation && ! x.meta.broken) (lib.attrValues p))" --keep-going
```
and agree that only `agda-categories` seems broken
