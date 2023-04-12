From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Wed, 12 Apr 2023 16:06:18 +0000
Message-ID: <169116.rc1164349429@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1163767116@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1163767116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1164349429
X-GitHub-Login: lilyinstarlight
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

It pulls uid from the global config by default, so it should already be set to 0 from [`misc/ids.nix`](https://github.com/NixOS/nixpkgs/blob/3fb8eedc450286d5092e4953118212fa21091b3b/nixos/modules/misc/ids.nix#L42) and [`config/users-groups.nix`](https://github.com/NixOS/nixpkgs/blob/3fb8eedc450286d5092e4953118212fa21091b3b/nixos/modules/config/users-groups.nix#L548), right?
