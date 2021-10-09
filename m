From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Sat, 09 Oct 2021 20:51:35 +0000
Message-ID: <119638.rc725535569@nixpkgs.nixlore.dev>
In-Reply-To: <119638.rc720346889@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.rc720346889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r725535569
X-GitHub-Login: Ma27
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

> Currently, the attribute set key is only used to define the app directory name. What about using the id value found in the appinfo/info.xml file instead?

The good thing about attr-sets is that it's easier to override a single value without having to re-define the entire list.

Also, while that's a nice addition, I think it's out-of-scope, I kept this PR open for way too long already :sweat_smile: 

Would you mind opening an issue for this? :)
