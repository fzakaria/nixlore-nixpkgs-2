From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playerctl: add daemon service
Date: Mon, 10 Jun 2024 12:09:21 +0000
Message-ID: <200654.rc1633142005@nixpkgs.nixlore.dev>
In-Reply-To: <200654.rc1633028511@nixpkgs.nixlore.dev>
References: <200654@nixpkgs.nixlore.dev> <200654.rc1633028511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200654#discussion_r1633142005
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/playerctld.nix b/nixos/modules/services/desktops/playerctld.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    
> +    systemd.user.services.playerctld = {
> +      description = "Playerctld daemon to track media player activity";
> +      wantedBy = [ "default.target" ];

Notice that this is a user service, multi-user is for system services.
