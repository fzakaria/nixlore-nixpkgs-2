From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Thu, 15 Jun 2023 20:07:26 +0000
Message-ID: <237824.rc1231485494@nixpkgs.nixlore.dev>
In-Reply-To: <237824.r1482294926@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.r1482294926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1231485494
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/guacamole.nix b/nixos/modules/services/web-apps/guacamole.nix
> @@ -0,0 +1,136 @@
> [...]
> +          Configuration written to $GUACAMOLE_HOME/user-mapping.xml
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.guacamole = {

this service could do with some serious hardening (cf `systemd-analyze security guacamole.service`). does it have to run as root? does it need access to all homedirs? does it need to load kernel modules? and so on. services should only run as root or other highly privileged credentials if it's *absolutely* necessary
