From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: add support for pam_gnupg
Date: Wed, 23 Sep 2020 18:47:21 +0000
Message-ID: <97726.rc493814812@nixpkgs.nixlore.dev>
In-Reply-To: <97726.rc493749994@nixpkgs.nixlore.dev>
References: <97726@nixpkgs.nixlore.dev> <97726.rc493749994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97726#discussion_r493814812
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -397,6 +434,10 @@ let
>                   " kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5")}
>                ${optionalString cfg.enableGnomeKeyring
>                  "auth optional ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so"}
> +              ${optionalString cfg.gnupg.enable
> +                "auth optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so"
> +                + optionalString (cfg.gnupg.enable && cfg.gnupg.storeOnly) " store-only"

Nope, `no-autostart` is only for the lines beginning with `session`; similarly, `store-only` is only for lines beginning with `auth`.
