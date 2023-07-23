From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: Use API to merge / override configurations
Date: Sun, 23 Jul 2023 07:44:18 +0000
Message-ID: <230196.rc1271399458@nixpkgs.nixlore.dev>
In-Reply-To: <230196.rc1271344331@nixpkgs.nixlore.dev>
References: <230196@nixpkgs.nixlore.dev> <230196.rc1271344331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230196#discussion_r1271399458
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -51,25 +53,69 @@ let
> [...]
> +  /* Now we update the subOption "options", "gui" and "ldap" one by one, in
> +  order to not override the folders and devices we handled in the previous
> +  Nix Loop. */
> +  (lib.concatStringsSep "\n" (map (subOption:
> +    optionalString (builtins.hasAttr subOption cleanedConfig) ''
> +      curl -X PUT -d ${escapeShellArg (builtins.toJSON cleanedConfig.${subOption})} \
> +        ${cfg.guiAddress}/rest/config/${subOption}
> +    '') [ "options" "gui" "ldap" ])

> wouldn't it be better to filter those keys we already pushed? maybe syncthing adds new config keys at some point and then we have to touch this code again

Great idea! It also prevents `curl` commands from being concatenated if e.g the `subOption` is not defined in `cleanedConfig`.
