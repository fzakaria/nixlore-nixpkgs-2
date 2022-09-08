From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make swraid optional
Date: Thu, 08 Sep 2022 09:19:15 +0000
Message-ID: <183314.rc965713506@nixpkgs.nixlore.dev>
In-Reply-To: <183314.rc960368533@nixpkgs.nixlore.dev>
References: <183314@nixpkgs.nixlore.dev> <183314.rc960368533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183314#discussion_r965713506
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

I'm not sure about LVM and swraid actually, but I know that cryptsetup fails in weird ways (opening a volume just hangs) if you only install the package and not the udev rules. The installer should have full support, not just the packages available.
