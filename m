From: "AberDerBart" <AberDerBart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpdscheduler: init at 1.0.0, nixos/mpdscheduler: init
Date: Tue, 01 Sep 2020 06:58:35 +0000
Message-ID: <96838.rc480894403@nixpkgs.nixlore.dev>
In-Reply-To: <96838.rc480359008@nixpkgs.nixlore.dev>
References: <96838@nixpkgs.nixlore.dev> <96838.rc480359008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96838#discussion_r480894403
X-GitHub-Login: AberDerBart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpdscheduler.nix b/nixos/modules/services/audio/mpdscheduler.nix
> @@ -0,0 +1,59 @@
> [...]
> +      description = "whether to wait for mpd to start before starting, set to false if mpdscheduler is connecting to mpd on another machine";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.mpdscheduler = {
> +      wantedBy = [ "multi-user.target" ];
> +      environment = {

These are all options supported by now. Yes, it is configured using only environment variables.
