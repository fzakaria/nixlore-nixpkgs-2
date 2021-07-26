From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Mon, 26 Jul 2021 20:58:13 +0000
Message-ID: <119638.rc676939753@nixpkgs.nixlore.dev>
In-Reply-To: <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r676939753
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -79,6 +80,20 @@ in {
> [...]
>      };
> +    datadir = mkOption {
> +      type = types.nullOr types.str;
> +      default = null;
> +      description = ''
> +          Data storage path of nextcloud.  Will be <xref linkend="opt-services.nextcloud.home" /> by default.
> +          This folder will be populated with a config.php and data folder which contains the state of the instance (excl the database).";
> +        example = "/mnt/nextcloud-files

This should be an attribute and not part of the description.
