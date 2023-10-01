From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: extend cc-wrapper and rewrite cudaStdenv to properly solve libstdc++ issues
Date: Sun, 01 Oct 2023 15:12:45 +0000
Message-ID: <226165.c1742111456@nixpkgs.nixlore.dev>
In-Reply-To: <226165@nixpkgs.nixlore.dev>
References: <226165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226165#issuecomment-1742111456
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, is there any quick-and-dirty way to fix this? 

The current "quick&dirty" way is to use `cudaPackages.backendStdenv` instead of `stdenv`, which should work to the same effect (expose the older nvcc-compatible gcc with the newer nixpkgs-compatible libstdc++). Somehow we didn't patch opencv to use the hack: https://github.com/NixOS/nixpkgs/blob/f8387ffc769bd79dc220e9da40a0ca985b0d463b/pkgs/development/libraries/opencv/4.x.nix#L263

Usage example: https://github.com/NixOS/nixpkgs/blob/f8387ffc769bd79dc220e9da40a0ca985b0d463b/pkgs/development/libraries/xgboost/default.nix#L30

The present issue is open because `cudaPackages.backendStdenv` is implemented in a rather dumb and fragile way

> would it be possible to just patch/.override cuda and/or nvcc to use gcc12

There's a bunch of places where you could do the override, but you'll also likely need to add `--allow-unsupported-compiler` to something like `PREPEND_NVCC_FLAGS` and even then the build might fail depending on the cudatoolkit version. So far it'd seem it's more reliable to use the compiler nvidia declares compatible
