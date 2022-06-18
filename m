From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: better defaults for hardware acceleration
Date: Sat, 18 Jun 2022 15:08:43 +0000
Message-ID: <175439.rc900958950@nixpkgs.nixlore.dev>
In-Reply-To: <175439.rc884493604@nixpkgs.nixlore.dev>
References: <175439@nixpkgs.nixlore.dev> <175439.rc884493604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175439#discussion_r900958950
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -64,14 +64,16 @@ in
>          AmbientCapabilities = "";
>          CapabilityBoundingSet = "";
>  
> -        # ProtectClock= adds DeviceAllow=char-rtc r

It cannot do this anyway because the system call filter below blocks such system calls. I don't think an unprivileged user could do this anyway and setuid is not allowed either.
