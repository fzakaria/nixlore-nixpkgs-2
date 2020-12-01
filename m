From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etebase-server: init at 0.7.0
Date: Tue, 01 Dec 2020 00:28:25 +0000
Message-ID: <104003.rc532992847@nixpkgs.nixlore.dev>
In-Reply-To: <104003.patch.348f2d8e9c14@nixpkgs.nixlore.dev>
References: <104003@nixpkgs.nixlore.dev> <104003.patch.348f2d8e9c14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104003#discussion_r532992847
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etebase-server.nix b/nixos/modules/services/misc/etebase-server.nix
> @@ -0,0 +1,201 @@
> [...]
> +      "d '${cfg.dataDir}' - ${cfg.user} ${config.users.users.${cfg.user}.group} - -"
> +    ];
> +
> +    systemd.services.etebase-server = {
> +      description = "An Etebase (EteSync 2.0) server";
> +      after = [ "systemd-tmpfiles-setup.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      startAt = "5 minutes";

why?
