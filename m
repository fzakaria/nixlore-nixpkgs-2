From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add qtbase
Date: Fri, 27 Jan 2023 13:17:33 +0000
Message-ID: <212460.rc1088951902@nixpkgs.nixlore.dev>
In-Reply-To: <212460.patch.db509ab8becb@nixpkgs.nixlore.dev>
References: <212460@nixpkgs.nixlore.dev> <212460.patch.db509ab8becb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212460#discussion_r1088951902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
> @@ -59,6 +59,9 @@ with lib;
>        pinentry = super.pinentry.override { enabledFlavors = [ "curses" "tty" "emacs" ]; withLibsecret = false; };
>        qemu = super.qemu.override { gtkSupport = false; spiceSupport = false; sdlSupport = false; };
>        qrencode = super.qrencode.overrideAttrs (_: { doCheck = false; });
> +      qt5 = super.qt5.overrideScope' (self: super: {

We should name nested self and super something different like self'/super' to not shadow the outer variables.
