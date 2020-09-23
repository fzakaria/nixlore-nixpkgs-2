From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: add support for pam_gnupg
Date: Wed, 23 Sep 2020 17:02:20 +0000
Message-ID: <97726.rc493749994@nixpkgs.nixlore.dev>
In-Reply-To: <97726.patch.948e05bb281c@nixpkgs.nixlore.dev>
References: <97726@nixpkgs.nixlore.dev> <97726.patch.948e05bb281c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97726#discussion_r493749994
X-GitHub-Login: doronbehar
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

What about `cfg.gnupg.noAutostart`, shouldn't it be here as well?
