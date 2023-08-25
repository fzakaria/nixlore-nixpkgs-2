From: "saserr" <saserr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] healthchecks: add DB, DB_NAME and support for several _FILE options
Date: Fri, 25 Aug 2023 17:50:04 +0000
Message-ID: <251323.rc1305970262@nixpkgs.nixlore.dev>
In-Reply-To: <251323.rc1305947588@nixpkgs.nixlore.dev>
References: <251323@nixpkgs.nixlore.dev> <251323.rc1305947588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251323#discussion_r1305970262
X-GitHub-Login: saserr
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

This was already overridable through `healthchecks.settings` because it is being read from environment in `local_setting.py` and the default path was defined in the environment above. I just moved it here and documented it. Note that it was already mentioned in description for `healthchecks.settings` too.

I am happy to remove this change if you think it creates unnecessary confusion. I actually don't need it and only wanted to clean things up a bit.
