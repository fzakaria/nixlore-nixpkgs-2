From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Fri, 07 Jan 2022 02:49:57 +0000
Message-ID: <150548.rc779995408@nixpkgs.nixlore.dev>
In-Reply-To: <150548.r846239794@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev> <150548.r846239794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#discussion_r779995408
X-GitHub-Login: jansol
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

These conflict with each other, you can only assign `systemd{.user}.services.${cfg.sessionManager.package.unitName}` once so to set both it has to be done with an object rather than standalone attributes, i.e.:
```
systemd.services."${cfg.sessionManager.package.unitName}" = {
  enable = if cfg.sessionManager.enable then cfg.systemWide else false;
  wantedBy = [ "pipewire.service" ];
};
systemd.user.services."${cfg.sessionManager.package.unitName}" = {
  enable = if cfg.sessionManager.enable then !cfg.systemWide else false;
  wantedBy = [ "pipewire.service" ];
};
```

But as mentioned in another comment it's probably better to not do this whole dance at all and just get rid of `service.pipewire.sessionManager` completely. The only thing it gets us atm is it says that two places are trying to set the option, and there is an assertion to guard against that anyway.
