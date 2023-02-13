From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add fastai
Date: Mon, 13 Feb 2023 03:48:55 +0000
Message-ID: <215614.rc1103969830@nixpkgs.nixlore.dev>
In-Reply-To: <215614.rc1103668414@nixpkgs.nixlore.dev>
References: <215614@nixpkgs.nixlore.dev> <215614.rc1103668414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215614#discussion_r1103969830
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastai/default.nix b/pkgs/development/python-modules/fastai/default.nix
> @@ -0,0 +1,53 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, fastprogress
> +, fastcore
> +, fastdownload
> +, torchvision-bin

Hmm, torchvision-bin doesn't seem correct.

The default `torch` package doesn't depend on CUDA (see `torchWithCuda`).  However, for license reasons  `torchWithCuda` and any packages depending on it won't be built on Hydra.  Probably it's best to either (a) depend on `torch` and then users can override to set `torch = torch{With/Without}Cuda` or (b) depend on a `torch` only in `buildInputs` and let users choose which torch is present at runtime (as with `torchmetrics`) but I don't know which is preferable.
