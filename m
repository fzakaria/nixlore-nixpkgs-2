From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] healthchecks: add DB, DB_NAME and support for several _FILE options
Date: Fri, 25 Aug 2023 17:42:44 +0000
Message-ID: <251323.rc1305962700@nixpkgs.nixlore.dev>
In-Reply-To: <251323.rc1305947588@nixpkgs.nixlore.dev>
References: <251323@nixpkgs.nixlore.dev> <251323.rc1305947588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251323#discussion_r1305962700
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -118,6 +117,15 @@ in
> [...]
> +          STATIC_ROOT = mkOption {
> +            type = types.str;
> +            default = cfg.dataDir + "/static";
> +            defaultText = lib.literalExpression ''
> +              config.${opt.dataDir} + "/static"
> +            '';
> +            description = lib.mdDoc "State directory for dynamically generated static files.";
> +          };

> Wouldn't it be easier to override the package and change the files in there?

The files are generated dynamically by the manage.py script, so I fail to see how overriding would improve things here?
