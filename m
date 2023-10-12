From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Thu, 12 Oct 2023 19:07:05 +0000
Message-ID: <259068.rc1357277736@nixpkgs.nixlore.dev>
In-Reply-To: <259068.patch.8cb8035e87d7@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.patch.8cb8035e87d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1357277736
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -307,6 +308,7 @@ in buildPythonPackage rec {
>        cuda_nvrtc.lib
>        cuda_nvtx.dev
>        cuda_nvtx.lib # -llibNVToolsExt
> +      cudatoolkit

The premise of the redist packages (`cuda_*`) is that we can avoid dependence on `cudatoolkit` which is heavyweight and targeted for eventual deprecation. Let's add only the redist packages that are necessary to build here.
