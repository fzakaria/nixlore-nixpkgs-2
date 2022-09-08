From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make swraid optional
Date: Thu, 08 Sep 2022 01:32:53 +0000
Message-ID: <183314.rc965424914@nixpkgs.nixlore.dev>
In-Reply-To: <183314.rc960368533@nixpkgs.nixlore.dev>
References: <183314@nixpkgs.nixlore.dev> <183314.rc960368533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183314#discussion_r965424914
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
> @@ -105,6 +105,11 @@ with lib;
>          systemdStage1Network
>        ];
>  
> +    boot.initrd.services = {
> +      lvm.enable = true;
> +      swraid.enable = true;
> +    };
> +

@lheckemann Not that it matters much, but shouldn't those just be added to `systemPackages`? Shouldn't need to be in initrd for the installer since the installer doesn't boot off LVM or mdraid.
