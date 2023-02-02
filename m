From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd stage 1: Fix gzip wrapping
Date: Thu, 02 Feb 2023 01:02:16 +0000
Message-ID: <214048.rc1093901165@nixpkgs.nixlore.dev>
In-Reply-To: <214048.rc1093807348@nixpkgs.nixlore.dev>
References: <214048@nixpkgs.nixlore.dev> <214048.rc1093807348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214048#discussion_r1093901165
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

Fair enough.

I was thinking that this would be a short-lived workaround, so knowing what and where to remove would be valuable, but it might end up like `.systemd-cryptsetup-wrapped` and stick around.

Basically, I don't care / don't think it matters either way!
