From: "AberDerBart" <AberDerBart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpdscheduler: init at 1.0.0, nixos/mpdscheduler: init
Date: Wed, 09 Sep 2020 08:09:06 +0000
Message-ID: <96838.rc485419866@nixpkgs.nixlore.dev>
In-Reply-To: <96838.rc485230977@nixpkgs.nixlore.dev>
References: <96838@nixpkgs.nixlore.dev> <96838.rc485230977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96838#discussion_r485419866
X-GitHub-Login: AberDerBart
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

It didn't work:
```
systemd-tmpfiles[584]: Detected unsafe path transition /var/lib/mpd → /var/lib/mpd/music during canonicalization of /var/lib/mpd/music.
```
as `/var/lib/mpd/` belongs to user `mpd`, not `root`. 
However, 
```
systemd.tmpfiles.rules = [ "L /var/lib/music/Blue_Wave_Theory_-_04_-_Skyhawk_Beach.mp3 - - - - ${track}" ];
```
did (with setting `follow_outside_symlinks "yes"` in `mpd.extraConfig`)
