From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Wed, 05 Apr 2023 18:02:32 +0000
Message-ID: <219778.rc1158846283@nixpkgs.nixlore.dev>
In-Reply-To: <219778.rc1153629069@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev> <219778.rc1153629069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#discussion_r1158846283
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -231,16 +232,17 @@ let
> [...]
> -        if cudaSupport then
> -          "sha256-n8wo+hD9ZYO1SsJKgyJzUmjRlsz45WT6tt5ZLleGvGY="
> -        else {
> -          x86_64-linux = "sha256-A0A18kxgGNGHNQ67ZPUzh3Yq2LEcRV7CqR9EfP80NQk=";
> -          aarch64-linux = "sha256-mU2jzuDu89jVmaG/M5bA3jSd7n7lDi+h8sdhs1z8p1A=";
> -          x86_64-darwin = "sha256-9nNTpetvjyipD/l8vKlregl1j/OnZKAcOCoZQeRBvts=";
> -          aarch64-darwin = "sha256-dOGUsdFImeOLcZ3VtgrNnd8A/HgIs/LYuH9GQV7A+78=";
> -        }.${stdenv.system} or (throw "unsupported system ${stdenv.system}");

I believe that error is actually not related to `fetchAttrs` and is instead due to the fact that we don't have a `aarch64-linux` entry in `cpuSrcs` in `bin.nix`. From the log,
```
error: attribute 'aarch64-linux' missing

       at .../pkgs/development/python-modules/jaxlib/bin.nix:80:30:

           79|
           80|   src = if !cudaSupport then cpuSrcs."${stdenv.hostPlatform.system}" else gpuSrc;
             |                              ^
           81|

       … while evaluating the attribute 'src.name'
```

I'll put together a fix, so that hopefully we can get ofborg to go green and finally merge this thing.

> was it missing before?

Idk, I suppose it may be possible that ofborg was erroring on jaxlib-bin all along and we didn't notice until now... Or maybe they added to the `aarch64-linux` platform to ofborg recently.
