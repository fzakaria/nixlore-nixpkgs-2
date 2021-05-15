From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Sat, 15 May 2021 16:14:04 +0000
Message-ID: <123046.rc632978052@nixpkgs.nixlore.dev>
In-Reply-To: <123046.rc632977103@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.rc632977103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r632978052
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless-ng.nix b/nixos/modules/services/misc/paperless-ng.nix
> @@ -0,0 +1,197 @@
> [...]
> +      after = [ "systemd-tmpfiles-setup.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = ''
> +        if [[ $(readlink ${cfg.dataDir}/paperless-ng-manage) != ${manage} ]]; then
> +          ln -sf ${manage} ${cfg.dataDir}/paperless-ng-manage
> +        fi
> +
> +        ${setupEnv}

`${setupEnv}` can indeed be removed.
