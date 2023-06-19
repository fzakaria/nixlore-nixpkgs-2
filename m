From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Mon, 19 Jun 2023 11:34:48 +0000
Message-ID: <237824.rc1233931688@nixpkgs.nixlore.dev>
In-Reply-To: <237824.patch.6cc1b175d367@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.patch.6cc1b175d367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1233931688
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/guacamole-server.nix b/nixos/modules/services/web-apps/guacamole-server.nix
> @@ -0,0 +1,131 @@
> [...]
> +        default = { };
> +        description = lib.mdDoc ''
> +          Configuration written to `$GUACAMOLE_HOME/guacamole.properties`
> +        '';
> +      };
> +
> +      logbackXml = lib.mkOption {
> +        type = lib.types.lines;

xml still doesn't compose like that at all. this should be either a plain `str` or, preferrably, a `path` (which also allows derivations, if anyone wants to merge things manually)
