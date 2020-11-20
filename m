From: "Rudi9719" <Rudi9719@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: ability to calls an external command
Date: Fri, 20 Nov 2020 23:58:44 +0000
Message-ID: <90490.rc528030949@nixpkgs.nixlore.dev>
In-Reply-To: <90490.rc440399128@nixpkgs.nixlore.dev>
References: <90490@nixpkgs.nixlore.dev> <90490.rc440399128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90490#discussion_r528030949
X-GitHub-Login: Rudi9719
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -463,6 +505,9 @@ let
>                "session optional ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so auto_start"}
>            ${optionalString (config.virtualisation.lxc.lxcfs.enable)
>                 "session optional ${pkgs.lxc}/lib/security/pam_cgfs.so -c all"}
> +
> +          ${optionalString (cfg.externalCommand != null)

In PAM, order very much matters. Especially when using enterprise solutions such as AD/SSSD etc. @flokli pointed me here from my issue #104346 where having pam_unix.so as required, and before pam_sss.so causes some major porblems. pam_unix.so will always fail a non-local account, so by requiring pam_unix.so all network/SSSD accounts will fail.
