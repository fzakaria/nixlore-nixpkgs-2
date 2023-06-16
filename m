From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Fri, 16 Jun 2023 17:43:43 +0000
Message-ID: <237824.rc1232550137@nixpkgs.nixlore.dev>
In-Reply-To: <237824.patch.6cc1b175d367@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.patch.6cc1b175d367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1232550137
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/guacamole-server.nix b/nixos/modules/services/web-apps/guacamole-server.nix
> @@ -0,0 +1,101 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    # Setup configuration files.
> +    environment.etc."${cfg.baseDir}/guacamole.properties".source = lib.optionalString

use `mkIf` here, not `optionalString`. assigning an empty source path is going to cause problems at some point.

as written it's not going to work anyway; `environment.etc` already prefixed an `/etc/` to its attributes. if the contents of this directory are fixed anyway `baseDir` probably shouldn't be a configurabe option anyway.
