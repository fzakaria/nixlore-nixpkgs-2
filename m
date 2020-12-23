From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpdscribble: init
Date: Wed, 23 Dec 2020 20:39:11 +0000
Message-ID: <97553.rc548217943@nixpkgs.nixlore.dev>
In-Reply-To: <97553.rc548170485@nixpkgs.nixlore.dev>
References: <97553@nixpkgs.nixlore.dev> <97553.rc548170485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97553#discussion_r548217943
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpdscribble.nix b/nixos/modules/services/audio/mpdscribble.nix
> @@ -0,0 +1,236 @@
> [...]
> +
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.mpdscribble = {
> +      after = [ "mpd.service" "network.target" ];

You could check if the user is connecting to `localhost` and conditionally add based on that.
