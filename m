From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Tue, 04 Jan 2022 12:00:08 +0000
Message-ID: <153426.rc778028348@nixpkgs.nixlore.dev>
In-Reply-To: <153426.patch.7678a5848c05@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev> <153426.patch.7678a5848c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#discussion_r778028348
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -194,7 +229,18 @@ in {
> [...]
> +        extraGroups = optional config.security.rtkit.enable "rtkit";
> +        description = "Pipewire system service user";
> +        isSystemUser = true;
> +      };
> +    };
> +
>      # https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/464#note_723554
> +    systemd.services.pipewire.environment."PIPEWIRE_LINK_PASSIVE" = "1";

@archseer Is this still necessary? The issue is closed.
