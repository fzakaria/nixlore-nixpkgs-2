From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Sun, 07 Jan 2024 13:40:09 +0000
Message-ID: <247256.rc1444008172@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1337876755@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1337876755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1444008172
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -4,6 +4,37 @@ with lib;
> [...]
> +    "km-00000816.ini"
> +    "km-0000100c.ini"
> +    "km-00010409.ini"
> +    "km-19360409.ini"
> +    "sesman.ini"
> +    "startwm.sh"
> +    "xrdp.ini"
> +    "xrdp_keyboard.ini"

Looking at the code, it seems there are 2 possible other ways to fix this:
- The code for `environment.etc` supports glob that seems to be not documented anywhere: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/etc/etc.nix#L24-L30
- We also have a `environment.etc.<name>.mode` (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/etc/etc.nix#L122-L131) that when set will copy the files instead of symlink

I think using one of those 2 options or even both should allow us to add those files to the correct place without hardcoding the files.
