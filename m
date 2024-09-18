From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildTensorRTPackage: expose function
Date: Wed, 18 Sep 2024 17:33:12 +0000
Message-ID: <220007.c2359044921@nixpkgs.nixlore.dev>
In-Reply-To: <220007@nixpkgs.nixlore.dev>
References: <220007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220007#issuecomment-2359044921
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this regressed in 24.05:

```
$ nix eval nixpkgs/nixos-23.11#cudaPackages.buildTensorRTPackage
«lambda buildTensorRTPackage @ /nix/store/g8zzlf6drg73c987ii390yicq4c0j778-source/pkgs/development/libraries/science/math/tensorrt/extension.nix:8:26»

$ nix eval nixpkgs/nixos-24.05#cudaPackages.buildTensorRTPackage
error: flake 'flake:nixpkgs/nixos-24.05' does not provide attribute 'packages.x86_64-linux.cudaPackages.buildTensorRTPackage', 'legacyPackages.x86_64-linux.cudaPackages.buildTensorRTPackage' or 'cudaPackages.buildTensorRTPackage
```

Issue appears to be that tensorrt is now coming instead from here: https://github.com/NixOS/nixpkgs/tree/nixos-24.05/pkgs/development/cuda-modules/tensorrt
