From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: allow change waybar package to use
Date: Mon, 06 Mar 2023 20:59:32 +0000
Message-ID: <218921.rc1127027066@nixpkgs.nixlore.dev>
In-Reply-To: <218921.patch.ffcf148a8dd6@nixpkgs.nixlore.dev>
References: <218921@nixpkgs.nixlore.dev> <218921.patch.ffcf148a8dd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218921#discussion_r1127027066
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/waybar.nix b/nixos/modules/programs/waybar.nix
> @@ -5,16 +5,29 @@ with lib;
> [...]
> -
> -  config = mkIf config.programs.waybar.enable {
> -    systemd.user.services.waybar = {
> -      description = "Waybar as systemd service";
> -      wantedBy = [ "graphical-session.target" ];
> -      partOf = [ "graphical-session.target" ];
> -      script = "${pkgs.waybar}/bin/waybar";
> +    package = mkOption {

Instead of using `mkOption` directly you should use `mkPackageOptionMD` instead.
 ```
 package = mkPackageOptionMD pkgs "waybar" { };
 ```
