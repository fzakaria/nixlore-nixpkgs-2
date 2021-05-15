From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Sat, 15 May 2021 16:02:50 +0000
Message-ID: <123046.rc632976847@nixpkgs.nixlore.dev>
In-Reply-To: <123046.patch.6e1421013a29@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.patch.6e1421013a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r632976847
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless-ng.nix b/nixos/modules/services/misc/paperless-ng.nix
> @@ -0,0 +1,197 @@
> [...]
> +      };
> +      environment = env;
> +      after = [ "systemd-tmpfiles-setup.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = ''
> +        if [[ $(readlink ${cfg.dataDir}/paperless-ng-manage) != ${manage} ]]; then
> +          ln -sf ${manage} ${cfg.dataDir}/paperless-ng-manage
> +        fi

```suggestion
        ln -sf ${manage} ${cfg.dataDir}/paperless-ng-manage
```
