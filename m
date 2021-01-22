From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galene: init at 0.2
Date: Fri, 22 Jan 2021 14:41:56 +0000
Message-ID: <109414.rc562676971@nixpkgs.nixlore.dev>
In-Reply-To: <109414.rc562339062@nixpkgs.nixlore.dev>
References: <109414@nixpkgs.nixlore.dev> <109414.rc562339062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109414#discussion_r562676971
X-GitHub-Login: RaitoBezarius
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

I don't think I suggested this @rgrunbla :p
I suggested to change `pkgs.galene` occurrences by `cfg.package` and adding it a module entry so that everyone can change the package actually used, which is very useful when you want to pass a private package or overriden one without using overlays, etc. And afaik, it's quite classic in NixOS modules.
As for the `path` pattern, I have no strong feeling on this, I do not think it is necessary, we just need to do `${cfg.package}/bin/galene` in the `ExecStart` or something akin to this.
