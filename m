From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playerctl: add daemon service
Date: Sun, 09 Jun 2024 12:23:19 +0000
Message-ID: <200654.rc1632256390@nixpkgs.nixlore.dev>
In-Reply-To: <200654.patch.14422223df36@nixpkgs.nixlore.dev>
References: <200654@nixpkgs.nixlore.dev> <200654.patch.14422223df36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200654#discussion_r1632256390
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/playerctld.nix b/nixos/modules/services/desktops/playerctld.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +    package = lib.mkPackageOption pkgs "playerctl" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.user.services.playerctld = {
> +      description = "Playerctld daemon to track media player activity";
> +      wantedBy = [ "multi-user.target" ];

`multi-user.target` is for system services, it should be `default.target`
