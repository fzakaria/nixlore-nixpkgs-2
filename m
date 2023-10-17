From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Tue, 17 Oct 2023 22:47:27 +0000
Message-ID: <259068.rc1362896573@nixpkgs.nixlore.dev>
In-Reply-To: <259068.rc1357277736@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.rc1357277736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1362896573
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -307,6 +308,7 @@ in buildPythonPackage rec {
>        cuda_nvrtc.lib
>        cuda_nvtx.dev
>        cuda_nvtx.lib # -llibNVToolsExt
> +      cudatoolkit

We've recently merged https://github.com/NixOS/nixpkgs/pull/249259 which made torch work without the runfile-based `cudatoolkit`, and at that point cuda_cudart discovery did work. I'm not yet sure what could be the cause this is breaking now with the update
