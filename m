From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd stage 1: Fix gzip wrapping
Date: Thu, 02 Feb 2023 00:02:17 +0000
Message-ID: <214048.rc1093865364@nixpkgs.nixlore.dev>
In-Reply-To: <214048.rc1093807348@nixpkgs.nixlore.dev>
References: <214048@nixpkgs.nixlore.dev> <214048.rc1093807348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214048#discussion_r1093865364
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -168,6 +168,7 @@ in
>            "${config.boot.initrd.systemd.package.kbd}/bin/setfont"
>            "${config.boot.initrd.systemd.package.kbd}/bin/loadkeys"
>            "${config.boot.initrd.systemd.package.kbd.gzip}/bin/gzip" # Fonts and keyboard layouts are compressed
> +          "${config.boot.initrd.systemd.package.kbd.gzip}/bin/.gzip-wrapped"

@cole-h While that makes sense in general, I sort of question the validity of that comment in the first place. Are we really going to keep a list of all the places that refer to `.gzip-wrapped` in that comment? Why that one but not any other wrapped executables? e.g. We have an explicit reference to `.systemd-cryptsetup-wrapped` for the same reason, but no comment.

What are your thoughts?
