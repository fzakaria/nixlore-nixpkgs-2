From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: systemd initrd improvements
Date: Fri, 14 Nov 2025 12:18:13 +0000
Message-ID: <171021.rc2527297463@nixpkgs.nixlore.dev>
In-Reply-To: <171021.patch.89ace3967e0f@nixpkgs.nixlore.dev>
References: <171021@nixpkgs.nixlore.dev> <171021.patch.89ace3967e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171021#discussion_r2527297463
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -8,6 +8,24 @@ let
>  
>    cfg = config.services.udev;
>  
> +  initrdUdevRules = pkgs.runCommand "initrd-udev-rules" {} ''

In hind-sight I do not think this is doing what you think it's doing.


systemd by default loads all udev rules in `$out/lib/systemd/udev` so this just includes all the rules twice in the initrd. Not limit what rules get loaded.
