From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Fri, 16 Jun 2023 08:54:05 +0000
Message-ID: <237824.rc1231977534@nixpkgs.nixlore.dev>
In-Reply-To: <237824.rc1231476475@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.rc1231476475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1231977534
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/guacamole.nix b/nixos/modules/services/web-apps/guacamole.nix
> @@ -0,0 +1,136 @@
> [...]
> +        default = [ ];
> +        example = [ "ENVIRONMENT=production" ];
> +        description = lib.mdDoc "Environment Variables to pass to guacd";
> +      };
> +
> +      baseDir = lib.mkOption {
> +        type = lib.types.path;
> +        default = "/etc/guacamole";

not immediately, but if guacamole doesn't dump anything into `baseDir` you can just use `environment.etc.<path>.source` to link your config files instead of doing that in a preStart script. if you grep for something like that you should find plenty of examples.
