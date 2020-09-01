From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpdscheduler: init at 1.0.0, nixos/mpdscheduler: init
Date: Tue, 01 Sep 2020 10:33:45 +0000
Message-ID: <96838.rc481040425@nixpkgs.nixlore.dev>
In-Reply-To: <96838.rc480354770@nixpkgs.nixlore.dev>
References: <96838@nixpkgs.nixlore.dev> <96838.rc480354770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96838#discussion_r481040425
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpdscheduler.nix b/nixos/modules/services/audio/mpdscheduler.nix
> @@ -0,0 +1,59 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      environment = {
> +        MPD_HOST = "${cfg.host}";
> +        MPD_PORT = "${toString cfg.port}";
> +        MPDSCHEDULER_FADE_TIME = "${toString cfg.fadeTime}";
> +        MPDSCHEDULER_MAX_VOLUME = "${toString cfg.maxVolume}";
> +      };
> +      after = mkIf cfg.waitForMpd [ "mpd.service" ];

I want aware of this. I still might suggest the same thing I said and let the user override if the use another client (the software is called `mpdscheduler` afterall) or... not sure, looking forward to see what you decide.
