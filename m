From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/device-tree: make overlays more reliable
Date: Sat, 20 Aug 2022 07:08:24 +0000
Message-ID: <187528.rc950660673@nixpkgs.nixlore.dev>
In-Reply-To: <187528.patch.916ca8f2b0c2@nixpkgs.nixlore.dev>
References: <187528@nixpkgs.nixlore.dev> <187528.patch.916ca8f2b0c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187528#discussion_r950660673
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/device-tree/default.nix b/pkgs/os-specific/linux/device-tree/default.nix
> @@ -8,22 +8,29 @@ with lib; {
> [...]
> -          mv $dtb{,.in}
> -          fdtoverlay -o "$dtb" -i "$dtb.in" ${o.dtboFile};
> -          rm $dtb.in
> -        fi
> +        overlayCompat="$(fdtget -t s "${o.dtboFile}" / compatible)"
> +
> +        # skip incompatible and non-matching overlays
> +        [[ ! "$dtbCompat" =~ "$overlayCompat" ]] && continue

Maybe log this too, just to know why things are being skipped?
