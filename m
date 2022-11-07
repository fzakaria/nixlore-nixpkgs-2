From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xorg: improve splicing situtation
Date: Mon, 07 Nov 2022 05:50:36 +0000
Message-ID: <199912.c1305117796@nixpkgs.nixlore.dev>
In-Reply-To: <199912@nixpkgs.nixlore.dev>
References: <199912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199912#issuecomment-1305117796
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from ~45 failures to ~7, pretty good :)

btw im building with
```bash
nix-eval-jobs --flake ".#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.xorg" 2>/dev/null --impure \
  | jq '.drvPath | select(. != null)' \
  | xargs nix build -v --keep-going --no-link
```
