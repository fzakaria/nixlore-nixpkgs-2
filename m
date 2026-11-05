From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nccl: provide split outputs in the same vein as the rest of cudaPackages
Date: Thu, 05 Nov 2026 04:20:17 +0000
Message-ID: <253900.c6649580490@nixpkgs.nixlore.dev>
In-Reply-To: <253900@nixpkgs.nixlore.dev>
References: <253900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253900#issuecomment-6649580490
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this still an issue?

```bash
$ nix-instantiate --eval --strict -A cudaPackages.nccl.outputs --arg config '{ allowUnfree = true; cudaSupport = true; }'
[ "out" "dev" "static" ]

$ nix-instantiate --eval --strict -A cudaPackages.libcublas.outputs --arg config '{ allowUnfree = true; cudaSupport = true; }'
[ "out" "dev" "include" "lib" "static" "stubs" ]

$ nix-store --query --references $(nix-build --no-out-link -A cudaPackages.nccl.dev --arg config '{ allowUnfree = true; cudaSupport = true; }')
/nix/store/06wfw31rkm0fkkswbc3k1xgmm1m0fg8h-cuda13.4-nccl-2.32.3-1
/nix/store/n5rkf5mi8d31701dy9p301rl8941iaap-cuda13.4-nccl-2.32.3-1-dev

$ nix-store --query --references $(nix-build --no-out-link -A cudaPackages.libcublas.include --arg config '{ allowUnfree = true; cudaSupport = true; }')
```
