From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Fri, 03 Mar 2023 20:57:44 +0000
Message-ID: <218265.c1454120184@nixpkgs.nixlore.dev>
In-Reply-To: <218265@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#issuecomment-1454120184
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i believe a lot of these failures are existing... i am a bit surprised by `cudaPackages.nvidia_driver` failing though... what's going on there?

```
❯ nix build --impure --expr '(import (builtins.getFlake github:NixOS/nixpkgs/master) { config.allowUnfree = true;  }).cudaPackages.nvidia_driver'
error: Package ‘nvidia_driver-515.43.04’ in /nix/store/sl2zcv0g2m9bmj3x9l5dc29gpcd2r48w-source/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix:15 is marked as broken, refusing to evaluate.
```

damn, where is this happening
