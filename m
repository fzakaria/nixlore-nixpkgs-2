From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rewrite raspberrypi-builder.sh based on extlinux
Date: Mon, 22 Jun 2020 22:05:12 +0000
Message-ID: <91295.rc443851906@nixpkgs.nixlore.dev>
In-Reply-To: <91295.patch.88398294582a@nixpkgs.nixlore.dev>
References: <91295@nixpkgs.nixlore.dev> <91295.patch.88398294582a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295#discussion_r443851906
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh
> @@ -1,4 +1,4 @@
> -#! @bash@/bin/sh
> +#! @bash@/bin/bash -e

In #90119 it was decided to remove `-e` which is redundant because the `set -e` coming right after. (See the resolved discussion I can't link to because it's resolved in that PR.)

In some situations the script ends up being called in a way where the shebang is disregarded.
