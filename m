From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: better defaults for hardware acceleration
Date: Tue, 31 May 2022 12:34:37 +0000
Message-ID: <175439.rc885581884@nixpkgs.nixlore.dev>
In-Reply-To: <175439.rc884491686@nixpkgs.nixlore.dev>
References: <175439@nixpkgs.nixlore.dev> <175439.rc884491686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175439#discussion_r885581884
X-GitHub-Login: 06kellyjac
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

Same

```
$ ls /dev/dri/render* -l
crw-rw-rw- 1 root render 226, 128 May 28 22:38 /dev/dri/renderD128
```
