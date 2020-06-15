From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: ability to calls an external command
Date: Mon, 15 Jun 2020 19:30:48 +0000
Message-ID: <90490.rc440399128@nixpkgs.nixlore.dev>
In-Reply-To: <90490.patch.66d67b4df442@nixpkgs.nixlore.dev>
References: <90490@nixpkgs.nixlore.dev> <90490.patch.66d67b4df442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90490#discussion_r440399128
X-GitHub-Login: Mic92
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

I wonder if we should move this to a separate file. However there might be a reason we have a monolith here because the order matters?
