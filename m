From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: init at 2.3.2
Date: Wed, 17 May 2023 13:51:51 +0000
Message-ID: <231684.rc1196559108@nixpkgs.nixlore.dev>
In-Reply-To: <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev> <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684#discussion_r1196559108
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -0,0 +1,405 @@
> [...]
> +              description = mdDoc ''
> +                Path to the log directory, that pretalx logs message to.
> +              '';
> +            };
> +            static = mkOption {
> +              type = types.path;
> +              default = "${cfg.package.static}/";
> +              defaultText = literalExpression "\${config.${options.services.pretalx.package}}.static/";

TIL this is a thing, but the brackets seem mismatched.

```suggestion
              defaultText = literalExpression "\${config.${options.services.pretalx.package}.static}/";
```
