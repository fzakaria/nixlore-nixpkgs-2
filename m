From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_12: Finalize reorganizing the files
Date: Sat, 24 Apr 2021 10:19:41 +0000
Message-ID: <120506.c826070618@nixpkgs.nixlore.dev>
In-Reply-To: <120506@nixpkgs.nixlore.dev>
References: <120506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120506#issuecomment-826070618
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120506` at e4f8498c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- llvmPackages_12.libcxx
- llvmPackages_12.libcxxClang
- llvmPackages_12.libcxxStdenv
- llvmPackages_12.libcxxabi
- llvmPackages_12.lldClang

--------

Result of `nixpkgs-review pr 120506` at e4f8498c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- llvmPackages_12.libcxx
- llvmPackages_12.libcxxClang
- llvmPackages_12.libcxxStdenv
- llvmPackages_12.libcxxabi
- llvmPackages_12.lldClang

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/llvm/12/libcxxabi/default.nix:37:3:
```
   |
37 |   installPhase = if stdenv.isDarwin
   |   ^
```
