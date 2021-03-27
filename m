From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etebase-server: replace customIni with more flexible settings
Date: Sat, 27 Mar 2021 21:02:21 +0000
Message-ID: <113918.rc602791890@nixpkgs.nixlore.dev>
In-Reply-To: <113918.patch.290fcdfea8ca@nixpkgs.nixlore.dev>
References: <113918@nixpkgs.nixlore.dev> <113918.patch.290fcdfea8ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113918#discussion_r602791890
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etebase-server.nix b/nixos/modules/services/misc/etebase-server.nix
> @@ -77,58 +66,80 @@ in
> [...]
> +                description = ''
> +                  The path to a file containing the secret
> +                  used as django's SECRET_KEY.
> +                '';
> +              };
> +              media_root = mkOption {
> +                type = types.str;
> +                default = "${cfg.dataDir}/media";

Makes it clearer in docs that this depends on the configuration of the dataDir value.

```suggestion
                default = "${cfg.dataDir}/media";
                defaultText = "\${config.services.etebase-server.dataDir}/media";
```
