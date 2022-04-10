From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage-1-systemd: Handover between the systemds directly
Date: Sun, 10 Apr 2022 17:36:20 +0000
Message-ID: <167168.rc846818313@nixpkgs.nixlore.dev>
In-Reply-To: <167168.rc846693776@nixpkgs.nixlore.dev>
References: <167168@nixpkgs.nixlore.dev> <167168.rc846693776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167168#discussion_r846818313
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -367,7 +368,7 @@ in {
>  
>          "/etc/systemd/system.conf".text = ''
>            [Manager]
> -          DefaultEnvironment=PATH=/bin:/sbin
> +          DefaultEnvironment=PATH=/bin:/sbin ${optionalString (isBool cfg.emergencyAccess && cfg.emergencyAccess) "SYSTEMD_SULOGIN_FORCE=1"}

Does not seem to be the case, my services don't have the variable set
