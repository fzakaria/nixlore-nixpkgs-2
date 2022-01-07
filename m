From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Fri, 07 Jan 2022 10:01:49 +0000
Message-ID: <150548.rc780155077@nixpkgs.nixlore.dev>
In-Reply-To: <150548.rc779995408@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev> <150548.rc779995408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#discussion_r780155077
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -180,6 +195,12 @@ in {
>      systemd.user.sockets.pipewire.wantedBy = lib.mkIf cfg.socketActivation [ "sockets.target" ];
>      systemd.user.sockets.pipewire-pulse.wantedBy = lib.mkIf (cfg.socketActivation && cfg.pulse.enable) ["sockets.target"];
>  
> +    # also depend on the session manager if enabled
> +    systemd.services.${cfg.sessionManager.package.unitName}.enable = if cfg.sessionManager.enable then cfg.systemWide else false;
> +    systemd.services.${cfg.sessionManager.package.unitName}.wantedBy = [ "pipewire.service" ];
> +    systemd.user.services.${cfg.sessionManager.package.unitName}.enable = if cfg.sessionManager.enable then !cfg.systemWide else false;
> +    systemd.user.services.${cfg.sessionManager.package.unitName}.wantedBy = [ "pipewire.service" ];

All right, let's keep it simple for now then.
