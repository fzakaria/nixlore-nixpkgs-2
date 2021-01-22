From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galene: init at 0.2
Date: Fri, 22 Jan 2021 14:22:49 +0000
Message-ID: <109414.rc562663700@nixpkgs.nixlore.dev>
In-Reply-To: <109414.rc562339062@nixpkgs.nixlore.dev>
References: <109414@nixpkgs.nixlore.dev> <109414.rc562339062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109414#discussion_r562663700
X-GitHub-Login: aanderse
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

@RaitoBezarius can you speak to that? I'm not sure how that would help change the package or why it would be needed.
