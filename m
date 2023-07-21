From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: use upstream service file
Date: Fri, 21 Jul 2023 21:15:25 +0000
Message-ID: <242728.rc1271116271@nixpkgs.nixlore.dev>
In-Reply-To: <242728.patch.ba0f895f6605@nixpkgs.nixlore.dev>
References: <242728@nixpkgs.nixlore.dev> <242728.patch.ba0f895f6605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242728#discussion_r1271116271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/waybar.nix b/nixos/modules/programs/wayland/waybar.nix
> @@ -13,11 +13,9 @@ in
> [...]
> -    systemd.user.services.waybar = {
> -      description = "Waybar as systemd service";
> -      wantedBy = [ "graphical-session.target" ];
> -      partOf = [ "graphical-session.target" ];
> -      script = "${cfg.package}/bin/waybar";
> +    systemd = {
> +      packages = [ cfg.package ];
> +      user.services.waybar.wantedBy = [ "graphical-session.target" ];

Isn't that already here https://github.com/Alexays/Waybar/blob/master/resources/waybar.service.in#L13-L14 ?
