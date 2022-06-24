From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swapDevices: faster allocation
Date: Fri, 24 Jun 2022 10:06:10 +0000
Message-ID: <178839.rc905920212@nixpkgs.nixlore.dev>
In-Reply-To: <178839.patch.84f727634fb2@nixpkgs.nixlore.dev>
References: <178839@nixpkgs.nixlore.dev> <178839.patch.84f727634fb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178839#discussion_r905920212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -221,11 +221,13 @@ in
>                ''
>                  ${optionalString (sw.size != null) ''
>                    currentSize=$(( $(stat -c "%s" "${sw.device}" 2>/dev/null || echo 0) / 1024 / 1024 ))
> -                  if [ "${toString sw.size}" != "$currentSize" ]; then
> -                    dd if=/dev/zero of="${sw.device}" bs=1M count=${toString sw.size}
> -                    chmod 0600 ${sw.device}
> -                    ${optionalString (!sw.randomEncryption.enable) "mkswap ${sw.realDevice}"}
> +                  if test "${toString sw.size}" -gt "$currentSize"; then

Also please keep using `[`
