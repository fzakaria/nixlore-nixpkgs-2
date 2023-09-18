From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Mon, 18 Sep 2023 12:26:36 +0000
Message-ID: <249259.rc1328646589@nixpkgs.nixlore.dev>
In-Reply-To: <249259.rc1323635031@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev> <249259.rc1323635031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#discussion_r1328646589
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -184,6 +173,13 @@ in buildPythonPackage rec {
>        --replace "set(ROCM_PATH \$ENV{ROCM_PATH})" \
>          "set(ROCM_PATH \$ENV{ROCM_PATH})''\nset(ROCM_VERSION ${lib.concatStrings (lib.intersperse "0" (lib.splitString "." hip.version))})"
>    ''
> +  # Detection of NCCL version doesn't work particularly well when using the static binary.

Tracked in https://github.com/NixOS/nixpkgs/issues/255876 (need to verify that this isn't caused by Nixpkgs before reporting upstream).
