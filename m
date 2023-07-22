From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: Use API to merge / override configurations
Date: Sat, 22 Jul 2023 21:11:52 +0000
Message-ID: <230196.rc1271344632@nixpkgs.nixlore.dev>
In-Reply-To: <230196.patch.047fa8dbdfc3@nixpkgs.nixlore.dev>
References: <230196@nixpkgs.nixlore.dev> <230196.patch.047fa8dbdfc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230196#discussion_r1271344632
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -51,25 +53,69 @@ let
> [...]
> +    # All URLs and curl commands are based on: https://docs.syncthing.net/rest/config.html
> +    baseAddress = "${cfg.guiAddress}/rest/config/${conf_type}";
> +  in ((lib.optionalString (new_conf_IDs != []) ''
> +  # We iterate the IDs list, and run a curl -X POST command for each, that
> +  # should update that device/folder only.
> +  for id in ${new_conf_IDs}; do
> +    new_cfg=$(echo ${escapeShellArg (builtins.toJSON conf)} | ${jq} '.[] | select(.${GET_IdAttrName} == "'$id'")')
> +    # Quoting https://docs.syncthing.net/rest/config.html: > PUT takes an

if PUT takes an array, why don't we use this and push an array instead of iterating manually and POSTING each device/folder?
