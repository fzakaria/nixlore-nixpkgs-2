From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Fri, 01 Oct 2021 15:32:50 +0000
Message-ID: <119638.rc720346889@nixpkgs.nixlore.dev>
In-Reply-To: <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r720346889
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -79,6 +80,59 @@ in {
> [...]
> +      description = ''
> +        Data storage path of nextcloud.  Will be <xref linkend="opt-services.nextcloud.home" /> by default.
> +        This folder will be populated with a config.php and data folder which contains the state of the instance (excl the database).";
> +      '';
> +      example = "/mnt/nextcloud-file";
> +    };
> +    extraApps = mkOption {
> +      type = types.attrsOf types.package;

In the future, it would be nice to provide a set of tested Nextcloud apps. The user could then choose to enable a set of prepackaged Nextcloud apps or add its own. I'm not sure the current type would be convenient to choose an app amongst a predefined list.

A type such as `extraApps = types.listOf types.package` would then allow us to create the following type in the fututre `types.listOf (types.Or types.package (types.enum ['calendar' 'contact']))`.

Currently, the attribute set key is only used to define the app directory name. What about using the `id` value found in the `appinfo/info.xml` file instead?
