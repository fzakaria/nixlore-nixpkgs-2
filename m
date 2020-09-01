From: "AberDerBart" <AberDerBart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpdscheduler: init at 1.0.0, nixos/mpdscheduler: init
Date: Tue, 01 Sep 2020 07:05:35 +0000
Message-ID: <96838.rc480899647@nixpkgs.nixlore.dev>
In-Reply-To: <96838.rc480354770@nixpkgs.nixlore.dev>
References: <96838@nixpkgs.nixlore.dev> <96838.rc480354770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96838#discussion_r480899647
X-GitHub-Login: AberDerBart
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

I was considering this, but there are other players like `mopidy` that provide the same interface, therefore having `cfg.host == "localhost"` does not imply using `mpd` - on the other hand there is no such option for `mopidy`, so I guess I should include an option for that as well. or maybe have an option like `waitForPlayer` that points to a compatible player...
