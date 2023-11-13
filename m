From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 13 Nov 2023 21:10:21 +0000
Message-ID: <257525.rc1391710060@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1391675878@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1391675878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1391710060
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -416,13 +481,14 @@ let
> [...]
>  
> -          # We don't want to have any networking in the guest whatsoever.
> -          # Also, if any vlans are enabled, the guest will reboot
> -          # (with a different configuration for legacy reasons),
> -          # and spend 5 minutes waiting for the vlan interface to show up
> -          # (which will never happen).
> -          virtualisation.vlans = [];
> +          # We don't want to have any networking in the guest appart for the clevis tests.

Oh I see. We want `vlans = []` just to avoid any unnecessary network interactions with the installer, but we *have* to have it for clevis. And the part about it not working after reboot appears to be no longer true. So the part of the comment that you left is still accurate and justifies setting `vlans = []`, but the other part is inaccurate? Is that right?

In any case, `appart for` should probably say `apart from` :P
