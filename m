From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages: add jetson support
Date: Sat, 08 Jul 2023 20:14:30 +0000
Message-ID: <242050.c1627481122@nixpkgs.nixlore.dev>
In-Reply-To: <242050@nixpkgs.nixlore.dev>
References: <242050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242050#issuecomment-1627481122
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we introduce a cudaPackages_jetson package, what would you envision happening with `cudaFlags`

I pushed an example in the last commit: the idea would be just to override `cudaFlags` for the package set:
```
❯ nix eval .#pkgsCross.aarch64-multiplatform.cudaPackages.cuda_nvcc.manifestAttribute
"linux-sbsa"
❯ nix eval .#pkgsCross.aarch64-multiplatform.cudaPackages_jetson.cuda_nvcc.manifestAttribute
"linux-aarch64"
```

Instead of a hard-coded list, we could form one from `gpus.nix`. I looked into this, we might want to replace `dontDefaultAfter` with something like `jetsonCompatible` and `jetsonOnly`?

Jetson device owners may overlay their nixpkgs with `cudaPackages = final.cudaPackages_jetson` and get their opencv and pytorch running

What's maybe embarrassing is that `cudaPackages_jetson` would ignore user-specified `config.cudaCapabilities`

###### Alternatively,

we could introduce a `config.jetson :: bool` option and keep, as you point out, a single `cudaPackages` set
