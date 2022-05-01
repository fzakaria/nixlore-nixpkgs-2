From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: systemd initrd improvements
Date: Sun, 01 May 2022 05:17:52 +0000
Message-ID: <171021.rc862424365@nixpkgs.nixlore.dev>
In-Reply-To: <171021.patch.89ace3967e0f@nixpkgs.nixlore.dev>
References: <171021@nixpkgs.nixlore.dev> <171021.patch.89ace3967e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171021#discussion_r862424365
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -8,6 +8,24 @@ let
> [...]
> +  '';
> +
> +
> +  # networkd link files are used early by udev to set up interfaces early.
> +  # This must be done in stage 1 to avoid race conditions between udev and
> +  # network daemons.
> +  # TODO move this into the initrd-network module when it exists
> +  initrdLinkUnits = pkgs.runCommand "initrd-link-units" {} ''

I don't understand this. We don't have to do this in the old initrd, why should we have to with this one?
