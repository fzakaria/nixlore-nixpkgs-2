From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: riscv-pk build error
Date: Wed, 10 Mar 2021 05:45:26 +0000
Message-ID: <101492.c794920547@nixpkgs.nixlore.dev>
In-Reply-To: <101492@nixpkgs.nixlore.dev>
References: <101492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101492#issuecomment-794920547
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, so I think what happened here, is it tried to build riscv-pk for your native x86 build platform. The package is now correctly set as riscv-only, so if you try to build it for x86, you get
```
error: Package ‘riscv-pk-0.1pre438_e5846a2’ in pkgs/misc/riscv-pk/default.nix:36 is not supported on ‘x86_64-linux’, refusing to evaluate.
```
If you want to build it for riscv64, you can do `nix-build '<nixpkgs>' -A pkgsCross.riscv64.riscv-pk`.
