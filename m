From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: better defaults for hardware acceleration
Date: Tue, 31 May 2022 14:31:02 +0000
Message-ID: <175439.rc885716396@nixpkgs.nixlore.dev>
In-Reply-To: <175439.rc885262472@nixpkgs.nixlore.dev>
References: <175439@nixpkgs.nixlore.dev> <175439.rc885262472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175439#discussion_r885716396
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -64,14 +64,16 @@ in
> [...]
> -        # ProtectClock= adds DeviceAllow=char-rtc r
> -        DeviceAllow = "";
> +        # allow graphic cards
> +        DeviceAllow = [
> +          "/dev/dri/*"
> +        ];
> +        SupplementaryGroups = [ "video" ];
> +        PrivateDevices = false;

I think my wording was a bit ambiguous: I don't mind having PrivateDevices set to false, but since it should be the default behavior, why not remove this line entirely?
