From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galene: init at 0.2
Date: Fri, 22 Jan 2021 09:13:19 +0000
Message-ID: <109414.rc562489546@nixpkgs.nixlore.dev>
In-Reply-To: <109414.rc562339062@nixpkgs.nixlore.dev>
References: <109414@nixpkgs.nixlore.dev> <109414.rc562339062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109414#discussion_r562489546
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/galene.nix b/nixos/modules/services/web-apps/galene.nix
> @@ -0,0 +1,187 @@
> [...]
> +      ++ optional (cfg.groupsRootPath == defaultGroupsRootPath)
> +      "d '${cfg.groupsRootPath}' 0770 ${cfg.user} ${cfg.group}";
> +
> +    systemd.services.galene = {
> +      description = "galene";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ pkgs.galene ];

No, I think this is not needed, but that was proposed by @RaitoBezarius , as it would allow to easily change the package at some point if needed, I guess.
