From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mattermost: huge rewrite/refactor
Date: Sun, 30 Oct 2022 21:02:13 +0000
Message-ID: <198040.rc1008925976@nixpkgs.nixlore.dev>
In-Reply-To: <198040.patch.af554a9c1380@nixpkgs.nixlore.dev>
References: <198040@nixpkgs.nixlore.dev> <198040.patch.af554a9c1380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198040#discussion_r1008925976
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -166,179 +131,103 @@ in
> [...]
> +        ${pkgs.jq}/bin/jq -s '.[0] * .[1]' ${cfg.package}/config/config.json ${mattermostConfJSON} > "${cfg.configDir}/config.json"
> +      '' + lib.optionalString cfg.mutableConfig ''
> +        if ! test -e "${cfg.configDir}/.initial-created"; then
> +          ${pkgs.jq}/bin/jq -s '.[0] * .[1]' ${cfg.package}/config/config.json ${mattermostConfJSON} > "${cfg.configDir}/config.json"
> +          touch "${cfg.configDir}/.initial-created"
> +        fi
> +      '' + lib.optionalString (cfg.mutableConfig && cfg.preferNixConfig) ''
> +        echo $(${pkgs.jq}/bin/jq -s '.[0] * .[1]' "${cfg.configDir}/config.json" ${mattermostConfJSON}) > "${cfg.configDir}/config.json"

Quotes around the toplevel $(...)
