From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Wed, 22 Nov 2023 17:55:04 +0000
Message-ID: <259068.rc1402482259@nixpkgs.nixlore.dev>
In-Reply-To: <259068.rc1357277736@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.rc1357277736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1402482259
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -307,6 +308,7 @@ in buildPythonPackage rec {
>        cuda_nvrtc.lib
>        cuda_nvtx.dev
>        cuda_nvtx.lib # -llibNVToolsExt
> +      cudatoolkit

> Naive question: why including `cudatoolkit` is that problematic ? When you get the `whl` (binary) version of torch, it includes a full cuda binary right ? Why would it be a problem to have that for the source-based version ? Maybe I missed something...

Fun fact: they actually have a bunch of scripts which manually unpack things and `rm`/`cp` libraries around to try to include only those CUDA dependencies which are needed before they upload their wheels. You can see the mountain of bash here: https://github.com/pytorch/builder
