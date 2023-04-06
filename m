From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: bump cudaPackages_11 -> cudaPackages_12
Date: Thu, 06 Apr 2023 02:21:53 +0000
Message-ID: <222778.c1498401724@nixpkgs.nixlore.dev>
In-Reply-To: <222778@nixpkgs.nixlore.dev>
References: <222778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222778#issuecomment-1498401724
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not familiar with the derivation for pytorch, but I see it's coded to accept nixpkgs' default library for CUDA. Should that be left [as-is](https://github.com/nviets/nixpkgs/blob/master/pkgs/development/python-modules/torch/default.nix#L2) to build with 11.8, or should it be an option? I was under the impression in my [xgboost update](https://github.com/nviets/nixpkgs/blob/xgboost175/pkgs/development/libraries/xgboost/default.nix#L11) that it's better to have a configurable version of CUDA using `cudaPackages ? {}`. If pytorch should also have the option, should it be handled here or in a separate PR?
