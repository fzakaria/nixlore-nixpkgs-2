From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: cannot use `override` on packages
Date: Thu, 05 Nov 2026 04:54:15 +0000
Message-ID: <250549.c6650034425@nixpkgs.nixlore.dev>
In-Reply-To: <250549@nixpkgs.nixlore.dev>
References: <250549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250549#issuecomment-6650034425
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is fixed now

```bash
$ nix-instantiate -E '(import ./. { config = { allowUnfree = true; cudaSupport = true; }; }).cudaPackages.libcublas.override { }'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/y9rk7ckpkpyrn0j0rv88r29sapm1ibwx-cuda13.4-libcublas-13.8.2.12.drv
```
