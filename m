From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Thu, 30 Nov 2023 01:16:22 +0000
Message-ID: <259068.rc1410045569@nixpkgs.nixlore.dev>
In-Reply-To: <259068.patch.8cb8035e87d7@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.patch.8cb8035e87d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1410045569
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -160,6 +165,7 @@ in buildPythonPackage rec {
>    ];
>  
>    postPatch = lib.optionalString rocmSupport ''
> +    rm cmake/Modules/FindCUDAToolkit.cmake

@GaetanLepage you moved it into `postPatch`, but you moved it into block which happens when `rocmSupport` is enabled.

Instead, consider the change I did here to properly guard it: https://github.com/ConnorBaker/nixpkgs/commit/6d8c6ac313ec6327a0477238703a0f160fcec445#diff-59c22b0fc67d897077e55030166ca816d19c80b7767b2ad486bc0aaa2a772115R193-R197
