From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Wed, 12 Apr 2023 07:59:49 +0000
Message-ID: <169116.rc1163767116@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.dd392d7c7694@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.dd392d7c7694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1163767116
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -445,6 +493,31 @@ in {
>          "${pkgs.libfido2}/lib/libfido2.so.1"
>        ] ++ jobScripts;
>  
> +      users = {
> +        root = {};

Wouldn't it be a good idea to force UID 0 here? Just in case
