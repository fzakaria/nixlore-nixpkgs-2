From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpdscheduler: init at 1.0.0, nixos/mpdscheduler: init
Date: Wed, 09 Sep 2020 11:31:59 +0000
Message-ID: <96838.rc485539455@nixpkgs.nixlore.dev>
In-Reply-To: <96838.rc485230977@nixpkgs.nixlore.dev>
References: <96838@nixpkgs.nixlore.dev> <96838.rc485230977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96838#discussion_r485539455
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mpdscheduler.nix b/nixos/tests/mpdscheduler.nix
> @@ -0,0 +1,138 @@
> [...]
> +            name "alsa"
> +            mixer_type "null"
> +          }
> +
> +          log_level "verbose"
> +        '';
> +      };
> +      systemd.services.musicService = musicService {};

I specifically set the folder to something other than `/var/lib/mpd/music` to avoid the unsafe transition. If you want to use `/var/lib/mpd/music` you can set the owner to `mpd`, as you noticed:
```
systemd.tmpfiles.rules = [ "C /var/lib/music/Blue_Wave_Theory_-_04_-_Skyhawk_Beach.mp3 - mpd mpd - ${track}" ];
```
