From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation/bootspec: make initrd optional, serialize system, precise extensions' type
Date: Wed, 21 Dec 2022 23:33:21 +0000
Message-ID: <207163.rc1054936487@nixpkgs.nixlore.dev>
In-Reply-To: <207163.rc1054893904@nixpkgs.nixlore.dev>
References: <207163@nixpkgs.nixlore.dev> <207163.rc1054893904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207163#discussion_r1054936487
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
> @@ -19,13 +19,15 @@ let
>            (builtins.toJSON
>            {
>              v1 = {
> +              system = config.boot.kernelPackages.stdenv.hostPlatform.system;

Correct :D.

Maybe, @roberth or @Ericson2314 may have better ideas about this.
