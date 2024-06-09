From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playerctl: add daemon service
Date: Sun, 09 Jun 2024 12:20:47 +0000
Message-ID: <200654.rc1632256030@nixpkgs.nixlore.dev>
In-Reply-To: <200654.rc1632115265@nixpkgs.nixlore.dev>
References: <200654@nixpkgs.nixlore.dev> <200654.rc1632115265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200654#discussion_r1632256030
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/playerctld.nix b/nixos/modules/services/desktops/playerctld.nix
> @@ -0,0 +1,30 @@
> [...]
> +  options.services.playerctld = {
> +    enable = mkEnableOption (lib.mdDoc "the playerctld daemon");
> +
> +    package = mkPackageOption pkgs "playerctl" { };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];

Sorry, I take this back. It's done everywhere, and in this case, the daemon can also be controlled by subcommands.
