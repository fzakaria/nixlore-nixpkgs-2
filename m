From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Thu, 15 Jun 2023 19:57:47 +0000
Message-ID: <237824.rc1231476475@nixpkgs.nixlore.dev>
In-Reply-To: <237824.r1482294926@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.r1482294926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1231476475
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

stuffing things into `/etc` directly probably isn't such a good idea. would be much nicer to have them in a directory already known for containing persistent state (eg `/var/lib`), and putting only a symlink to that into `/etc`.

does the application write to this directory at all, in normal use? if not we should consider handling it as just `environment.etc` entries instead of building a directory from scratch.
