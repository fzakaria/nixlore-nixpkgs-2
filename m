From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation/bootspec: make initrd optional, serialize system, precise extensions' type
Date: Wed, 21 Dec 2022 23:47:25 +0000
Message-ID: <207163.rc1054944191@nixpkgs.nixlore.dev>
In-Reply-To: <207163.rc1054893904@nixpkgs.nixlore.dev>
References: <207163@nixpkgs.nixlore.dev> <207163.rc1054893904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207163#discussion_r1054944191
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
> @@ -19,13 +19,15 @@ let
>            (builtins.toJSON
>            {
>              v1 = {
> +              system = config.boot.kernelPackages.stdenv.hostPlatform.system;

Anything that isn't `config.nixpkgs.*system` is good, because those were trash.
I would've been happy with `pkgs.stdenv.hostPlatform.system`, but taking it from the kernel is perhaps more accurate? Anyway, lgtm.
