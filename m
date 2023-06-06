From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] composable_kernel: revert split output workaround
Date: Tue, 06 Jun 2023 01:40:40 +0000
Message-ID: <236183.rc1218770583@nixpkgs.nixlore.dev>
In-Reply-To: <236183.rc1218768197@nixpkgs.nixlore.dev>
References: <236183@nixpkgs.nixlore.dev> <236183.rc1218768197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236183#discussion_r1218770583
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/composable_kernel/default.nix b/pkgs/development/libraries/composable_kernel/default.nix
> @@ -14,108 +13,73 @@
> [...]
> -    ];
> -
> -    cmakeFlags = [
> -      "-DCMAKE_C_COMPILER=hipcc"
> -      "-DCMAKE_CXX_COMPILER=hipcc"
> -    ] ++ lib.optionals (gpuTargets != [ ]) [
> -      "-DGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
> -      "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"

We include this in case someone only wants to build for one or more GPU target(s), same for most other ROCm derivations.
