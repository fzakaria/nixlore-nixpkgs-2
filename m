From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: isl_0_20
Date: Thu, 20 Apr 2023 21:27:59 +0000
Message-ID: <226578.c1516968959@nixpkgs.nixlore.dev>
In-Reply-To: <226578@nixpkgs.nixlore.dev>
References: <226578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226578#issuecomment-1516968959
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What @Artturin said -- probably needs to have `autoreconfHook` run.

This worked for me:

```
nix build -f . -L pkgsCross.riscv64.isl_0_20
```

Is there a way to reproduce this without `riscv64` hardware?
