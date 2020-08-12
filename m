From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Wed, 12 Aug 2020 17:56:30 +0000
Message-ID: <93725.rc469439876@nixpkgs.nixlore.dev>
In-Reply-To: <93725.rc467508336@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.rc467508336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r469439876
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -25,17 +35,76 @@ in {
> [...]
> +        playback_mode "-1"
> +        capture_mode "-1"
> +      }
> +    '';
> +    environment.etc."alsa/conf.d/50-pipewire.conf" = mkIf cfg.alsa.enable {
> +      source = "${pkgs.pipewire}/share/alsa/alsa.conf.d/50-pipewire.conf";
> +    };
> +    environment.sessionVariables.LD_LIBRARY_PATH = "/run/current-system/sw/lib/pipewire";

I will note however, that if we did do this it would allow for better support of both 32bit programs on 64bit machines as well as sandboxed applications.
