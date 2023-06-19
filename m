From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Mon, 19 Jun 2023 11:36:10 +0000
Message-ID: <237824.rc1233932936@nixpkgs.nixlore.dev>
In-Reply-To: <237824.patch.a9508880249b@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.patch.a9508880249b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1233932936
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/guacamole-client.nix b/nixos/modules/services/web-apps/guacamole-client.nix
> @@ -0,0 +1,25 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    services.tomcat = {
> +      enable = true;
> +      webapps = [
> +        cfg.package
> +      ];
> +    };
> +  };

is this completely stand-alone? if it needs any of the guacamole configs in `/etc` we shouldn't split this into two services, but into `guacamole.enable{Server,Client}`
