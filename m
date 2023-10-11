From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] projecteur: patch udev rule
Date: Wed, 11 Oct 2023 19:59:21 +0000
Message-ID: <260492.rc1355704920@nixpkgs.nixlore.dev>
In-Reply-To: <260492.rc1355691478@nixpkgs.nixlore.dev>
References: <260492@nixpkgs.nixlore.dev> <260492.rc1355691478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260492#discussion_r1355704920
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/projecteur/default.nix b/pkgs/os-specific/linux/projecteur/default.nix
> @@ -10,27 +17,38 @@ mkDerivation rec {
> [...]
> -    sha256 = "sha256-kg6oYtJ4H5A6RNATBg+XvMfCb9FlhEBFjfxamGosMQg=";
> +    hash = "sha256-kg6oYtJ4H5A6RNATBg+XvMfCb9FlhEBFjfxamGosMQg=";
>    };
> 
>    postPatch = ''
>      sed '1i#include <array>' -i src/device.h # gcc12
> +    substituteInPlace 55-projecteur.rules.in \
> +      --replace 'KERNEL=="uinput", SUBSYSTEM=="misc", TAG+="uaccess", OPTIONS+="static_node=uinput' 'KERNEL=="uinput", SUBSYSTEM=="misc", TAG+="uaccess", OPTIONS+="static_node=uinput, GROUP="input", MODE="0660"'

Done :)
