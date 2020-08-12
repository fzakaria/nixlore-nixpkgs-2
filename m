From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Wed, 12 Aug 2020 17:52:57 +0000
Message-ID: <93725.rc469437739@nixpkgs.nixlore.dev>
In-Reply-To: <93725.rc469399457@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.rc469399457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r469437739
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -25,17 +35,76 @@ in {
> [...]
> +        vars [ PCM ]
> +        default "plug:pipewire"
> +        playback_mode "-1"
> +        capture_mode "-1"
> +      }
> +    '';
> +    environment.etc."alsa/conf.d/50-pipewire.conf" = mkIf cfg.alsa.enable {
> +      source = "${pkgs.pipewire}/share/alsa/alsa.conf.d/50-pipewire.conf";

I believe this is the preferred way as it is what the JACK module uses.

https://github.com/NixOS/nixpkgs/blob/dd0a47e7ae2f6f33298c61f75aff2652e0a2f6d6/nixos/modules/services/audio/jack.nix#L237
