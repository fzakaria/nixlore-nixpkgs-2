From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce: fix cross-compilation by using makeScopeWithSplicing
Date: Sun, 06 Nov 2022 23:23:03 +0000
Message-ID: <199769.c1304924175@nixpkgs.nixlore.dev>
In-Reply-To: <199769@nixpkgs.nixlore.dev>
References: <199769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199769#issuecomment-1304924175
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure how to review this since I don't know too much about these mechanics. Is there a good way to practically test this that you recommend?

```
nix-eval-jobs --flake ".#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.xfce" 2>/dev/null --impure | jq '.drvPath | select(. != null)' | xargs nix build -v --keep-going --no-link
```


or if you don't want to build all the packages

do 
```
nix build ".#pkgsCross.aarch64-multiplatform.xfce.libxfce4util"
```
before and after this pr
