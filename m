From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd stage 1: Fix gzip wrapping
Date: Wed, 01 Feb 2023 22:39:11 +0000
Message-ID: <214048.rc1093807348@nixpkgs.nixlore.dev>
In-Reply-To: <214048.patch.60c67903844d@nixpkgs.nixlore.dev>
References: <214048@nixpkgs.nixlore.dev> <214048.patch.60c67903844d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214048#discussion_r1093807348
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -168,6 +168,7 @@ in
>            "${config.boot.initrd.systemd.package.kbd}/bin/setfont"
>            "${config.boot.initrd.systemd.package.kbd}/bin/loadkeys"
>            "${config.boot.initrd.systemd.package.kbd.gzip}/bin/gzip" # Fonts and keyboard layouts are compressed
> +          "${config.boot.initrd.systemd.package.kbd.gzip}/bin/.gzip-wrapped"

Would it be valuable to add this location to the comment introduced in https://github.com/NixOS/nixpkgs/pull/211948?

https://github.com/NixOS/nixpkgs/blob/d29b1ecb89246c592ce53d8a8326358edec23ab0/pkgs/tools/compression/gzip/default.nix#L46
