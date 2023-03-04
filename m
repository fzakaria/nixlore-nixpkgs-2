From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make swraid optional
Date: Sat, 04 Mar 2023 02:26:35 +0000
Message-ID: <183314.rc1125227813@nixpkgs.nixlore.dev>
In-Reply-To: <183314.rc960368533@nixpkgs.nixlore.dev>
References: <183314@nixpkgs.nixlore.dev> <183314.rc960368533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183314#discussion_r1125227813
X-GitHub-Login: lheckemann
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

They should not be in stage 2 either unless specifically requested by the user. The current behaviour, which places LVM in _all_ non-container system closures and activates all LVM volume groups without the user having configured anything, is surprising at best and harmful at worst.

The `nixos-generate-config` changes, release notes, and `stateVersion`-based default should prevent this from breaking without notice for people who have installed their systems on LVM or mdraid.
