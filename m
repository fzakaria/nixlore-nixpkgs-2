From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: add support for pam_gnupg
Date: Mon, 12 Oct 2020 12:30:17 +0000
Message-ID: <97726.rc503262010@nixpkgs.nixlore.dev>
In-Reply-To: <97726.rc493749440@nixpkgs.nixlore.dev>
References: <97726@nixpkgs.nixlore.dev> <97726.rc493749440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97726#discussion_r503262010
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -474,6 +515,10 @@ let
>                 " kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5")}
>            ${optionalString (cfg.enableGnomeKeyring)
>                "session optional ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so auto_start"}
> +          ${optionalString cfg.gnupg.enable
> +              "session optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so"
> +              + optionalString (cfg.gnupg.enable && cfg.gnupg.noAutostart) " no-autostart"

You're absolutely right! I've fixed this in the latest commit
