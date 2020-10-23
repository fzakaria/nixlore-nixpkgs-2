From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Fri, 23 Oct 2020 19:44:28 +0000
Message-ID: <93725.rc511118656@nixpkgs.nixlore.dev>
In-Reply-To: <93725.rc510558116@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.rc510558116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r511118656
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -25,17 +35,78 @@ in {
> [...]
> +                                 ++ lib.optional cfg.pulse.enable pulse-libs;
>  
> -    systemd.packages = packages;
> +    systemd.packages = [ pkgs.pipewire ];
>  
>      systemd.user.sockets.pipewire.wantedBy = lib.mkIf cfg.socketActivation [ "sockets.target" ];
> -  };
> +    systemd.user.services.pipewire.bindsTo = [ "dbus.service" ];

Added
