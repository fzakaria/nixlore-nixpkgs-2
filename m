From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Tue, 04 Aug 2020 22:02:19 +0000
Message-ID: <93725.rc465355271@nixpkgs.nixlore.dev>
In-Reply-To: <93725.patch.57510bf522c9@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.patch.57510bf522c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r465355271
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -25,17 +27,74 @@ in {
> [...]
> +        capture_mode "-1"
> +      }
> +    '';
> +    environment.etc."alsa/conf.d/50-pipewire.conf".source = mkIf cfg.alsa.enable
> +      "${pkgs.pipewire}/share/alsa/alsa.conf.d/50-pipewire.conf";
> +    environment.sessionVariables.LD_LIBRARY_PATH =
> +      (optional cfg.jack.enable "${pkgs.pipewire.lib}/lib/pipewire-0.3/jack") ++
> +      (optional cfg.pulse.enable "${pkgs.pipewire.lib}/lib/pipewire-0.3/pulse");

Another way to do this is to link those into the systemPackages in the lib/ folder as glibc will automatically look for libraries there. This avoids the issue that users have to log out and back in for these changes to take effect.
