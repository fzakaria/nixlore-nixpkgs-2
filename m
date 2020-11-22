From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.15 -> 0.3.16
Date: Sun, 22 Nov 2020 10:37:27 +0000
Message-ID: <104553.rc528315497@nixpkgs.nixlore.dev>
In-Reply-To: <104553.patch.aca97840da9a@nixpkgs.nixlore.dev>
References: <104553@nixpkgs.nixlore.dev> <104553.patch.aca97840da9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104553#discussion_r528315497
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -60,28 +61,26 @@ in {
> [...]
> -    systemd.packages = [ pkgs.pipewire ];
> +    systemd.packages = [ pkgs.pipewire ] ++ lib.optional cfg.pulse-server.enable [ pkgs.pipewire.pulse-service ];
>  
>      # PipeWire depends on DBUS but doesn't list it. Without this booting
>      # into a terminal results in the service crashing with an error.
>      systemd.user.sockets.pipewire.wantedBy = lib.mkIf cfg.socketActivation [ "sockets.target" ];
> -    systemd.user.services.pipewire.bindsTo = [ "dbus.service" ];
> -    services.udev.packages = [ pkgs.pipewire ];

This looks strange to me, I haven't looked into it yet though.
