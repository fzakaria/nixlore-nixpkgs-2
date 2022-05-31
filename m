From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: better defaults for hardware acceleration
Date: Tue, 31 May 2022 07:00:15 +0000
Message-ID: <175439.rc885269530@nixpkgs.nixlore.dev>
In-Reply-To: <175439.rc884493604@nixpkgs.nixlore.dev>
References: <175439@nixpkgs.nixlore.dev> <175439.rc884493604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175439#discussion_r885269530
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -64,14 +64,16 @@ in
>          AmbientCapabilities = "";
>          CapabilityBoundingSet = "";
>  
> -        # ProtectClock= adds DeviceAllow=char-rtc r

I would personally replace this line with `ProtectClock = true`, now. I think I remember putting that comment here because there was a conflict between `ProtectClock = true` and `DeviceAllow = ""` / `PrivateDevices = true`, but it shouldn't bother us anymore. In any case, I don't see a usecase for jellyfin to modify the hardware / system clock.
