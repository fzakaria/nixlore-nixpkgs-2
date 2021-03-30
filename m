From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 30 Mar 2021 16:56:07 +0000
Message-ID: <113244.rc604272759@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r604272759
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/git.nix b/nixos/modules/services/misc/sourcehut/git.nix
> @@ -0,0 +1,222 @@
> [...]
> +        "d ${statePath} 0750 ${user} ${user} -"
> +        "d ${cfg.settings."${iniKey}".repos} 2755 ${user} ${user} -"
> +      ];
> +
> +      services = {
> +        gitsrht = import ./service.nix { inherit config pkgs lib; } scfg drv iniKey {
> +          after = [ "redis.service" "postgresql.service" "network.target" ];
> +          requires = [ "redis.service" "postgresql.service" ];

```suggestion
          bindsTo = [ "redis.service" "postgresql.service" ];
```
