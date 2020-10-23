From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Fri, 23 Oct 2020 02:27:10 +0000
Message-ID: <93725.rc510559320@nixpkgs.nixlore.dev>
In-Reply-To: <93725.patch.57510bf522c9@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.patch.57510bf522c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r510559320
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -25,17 +35,78 @@ in {
> [...]
> +        playback_mode "-1"
> +        capture_mode "-1"
> +      }
> +    '';
> +    environment.etc."alsa/conf.d/50-pipewire.conf" = mkIf cfg.alsa.enable {
> +      source = "${pkgs.pipewire}/share/alsa/alsa.conf.d/50-pipewire.conf";
> +    };
> +    environment.sessionVariables.LD_LIBRARY_PATH = [ "/run/current-system/sw/lib/pipewire" ];

We should make this conditional on alsa/jack/pulse support being enabled.
