From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: default askpass programs
Date: Tue, 16 Feb 2021 21:05:51 +0000
Message-ID: <113339.rc577137708@nixpkgs.nixlore.dev>
In-Reply-To: <113339.patch.2bb4609ab14f@nixpkgs.nixlore.dev>
References: <113339@nixpkgs.nixlore.dev> <113339.patch.2bb4609ab14f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113339#discussion_r577137708
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -8,13 +8,27 @@ let
> [...]
> +    # Use neutral askpass program if both are enabled
> +    if config.programs.seahorse.enable && xserverCfg.desktopManager.plasma5.enable then
> +      x11AskPass
> +    else if config.programs.seahorse.enable then
> +      # Seahorse ssh-askpass is used in GNOME3 and other gtk desktops
> +      "${pkgs.gnome3.seahorse}/libexec/seahorse/ssh-askpass"
> +    else if xserverCfg.desktopManager.plasma5.enable then
> +      "${plasma5.ksshaskpass.out}/bin/ksshaskpass"

Missing `pkgs.`?
