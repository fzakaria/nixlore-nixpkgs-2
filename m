From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-bin: 1.6.0 -> 1.7.0
Date: Wed, 28 Oct 2020 15:20:36 +0000
Message-ID: <101927.rc513532263@nixpkgs.nixlore.dev>
In-Reply-To: <101927.rc513454573@nixpkgs.nixlore.dev>
References: <101927@nixpkgs.nixlore.dev> <101927.rc513454573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101927#discussion_r513532263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/bin.nix b/pkgs/development/python-modules/pytorch/bin.nix
> @@ -39,6 +42,17 @@ in buildPythonPackage {
>      numpy
>      pyyaml
>      requests
> +    typing-extensions
> +  ];
> +
> +  # PyTorch are broken: the dataclasses wheel is required, but ships with
> +  # Python >= 3.7. Our dataclasses derivation is incompatible with >= 3.7.

Can we add a pythonAtLeast here?
