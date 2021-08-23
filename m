From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] binutils: 2.35.1 -> 2.38
Date: Mon, 23 Aug 2021 22:39:25 +0000
Message-ID: <134917.c904181603@nixpkgs.nixlore.dev>
In-Reply-To: <134917@nixpkgs.nixlore.dev>
References: <134917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134917#issuecomment-904181603
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change breaks cross-compiling `gcc` from `aarch64` to `armv7l` (tried `nix-build -A pkgs.pkgsCross.armv7l-hf-multiplatform.stdenv` on `aarch64` host), see [gcc.log](https://github.com/NixOS/nixpkgs/files/7032247/gcc.log).
> `x86_64` -> `armv7l` and `x86_64` -> `aarch64` is working fine.

I can't reproduce, on commit `2ab7fa56b0afc689d122dea6c40f6fc53757ee71` I can successfully build `/nix/store/6iikrl8h2k84ig7lr1qz3s5qph4nmdgf-stdenv-linux`.

```
[lovesegfault@aarch64:~/nixpkgs]$ git rev-parse HEAD
2ab7fa56b0afc689d122dea6c40f6fc53757ee71

[lovesegfault@aarch64:~/nixpkgs]$ uname -a
Linux aarch64.nixos.community 5.10.57 #1-NixOS SMP Sun Aug 8 07:05:24 UTC 2021 aarch64 GNU/Linux

[lovesegfault@aarch64:~/nixpkgs]$ nix-build -A pkgsCross.armv7l-hf-multiplatform.stdenv
/nix/store/6iikrl8h2k84ig7lr1qz3s5qph4nmdgf-stdenv-linux
```
