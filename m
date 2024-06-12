From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: sent a warning and alias it to transmission_3
Date: Wed, 12 Jun 2024 18:50:32 +0000
Message-ID: <258058.rc1636939364@nixpkgs.nixlore.dev>
In-Reply-To: <258058.patch.7645dde0593c@nixpkgs.nixlore.dev>
References: <258058@nixpkgs.nixlore.dev> <258058.patch.7645dde0593c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258058#discussion_r1636939364
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1294,6 +1294,10 @@ mapAliases ({
>    tokyo-night-gtk = tokyonight-gtk-theme; # Added 2024-01-28
>    tootle = throw "'tootle' has been removed as it is not maintained upstream. Consider using 'tuba' instead"; # Added 2024-02-11
>    tor-browser-bundle-bin = tor-browser; # Added 2023-09-23
> +  transmission = lib.warn "transmission has been replaced by transmission_3 and transmission_4, which are incompatible, please choose one and backup your data if you upgrade from 3 to 4" transmission_3; # Added 2024-06-10
> +  transmission-gtk = lib.warn "transmission-gtk has been replaced by transmission_3-gtk and transmission_4-gtk, which are incompatible, please choose one and backup your data if you upgrade from 3 to 4" transmission_3-gtk; # Added 2024-06-10
> +  transmission-qt = lib.warn "transmission-qt has been replaced by transmission_3-qt and transmission_4-qt, which are incompatible, please choose one and backup your data if you upgrade from 3 to 4" transmission_3-qt; # Added 2024-06-10

Maybe also mention the possible data loss and point to release notes? For example something like:

> transmission has been renamed to transmission_3 since transmission_4 is also available. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details).
