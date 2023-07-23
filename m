From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: Use API to merge / override configurations
Date: Sun, 23 Jul 2023 14:33:56 +0000
Message-ID: <230196.rc1271461378@nixpkgs.nixlore.dev>
In-Reply-To: <230196.rc1271455997@nixpkgs.nixlore.dev>
References: <230196@nixpkgs.nixlore.dev> <230196.rc1271455997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230196#discussion_r1271461378
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -51,25 +51,85 @@ let
> [...]
> +  ]) +
> +  /* Now we update the other settings defined in cleanedConfig which are not
> +  "folders" or "devices". */
> +  (lib.pipe cleanedConfig [
> +    builtins.attrNames
> +    (lib.subtractLists ["folders" "devices"])
> +    (map (subOption: ''
> +      curl -X PUT -d ${lib.escapeShellArg (builtins.toJSON cleanedConfig.${subOption})} \

> is there a reason to use PUT here and not POST as above?

Upstream doesn't mention `POST` as an option in [their docs](https://docs.syncthing.net/rest/config.html#rest-config-options-rest-config-ldap-rest-config-gui). Quoting:

> `GET` returns the respective object, `PUT` replaces the entire object and `PATCH` replaces only the given child objects.
