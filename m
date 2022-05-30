From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: better defaults for hardware acceleration
Date: Mon, 30 May 2022 07:12:59 +0000
Message-ID: <175439.rc884491686@nixpkgs.nixlore.dev>
In-Reply-To: <175439.patch.d09303b31d76@nixpkgs.nixlore.dev>
References: <175439@nixpkgs.nixlore.dev> <175439.patch.d09303b31d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175439#discussion_r884491686
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -64,14 +64,16 @@ in
> [...]
>  
> -        # ProtectClock= adds DeviceAllow=char-rtc r
> -        DeviceAllow = "";
> +        # allow graphic cards
> +        DeviceAllow = [
> +          "/dev/dri/*"
> +        ];
> +        SupplementaryGroups = [ "video" ];

The wiki also suggests `render`. However I don't think nixos has such a group.
