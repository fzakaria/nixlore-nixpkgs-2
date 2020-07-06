From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: Add rclone options
Date: Mon, 06 Jul 2020 20:39:16 +0000
Message-ID: <91424.rc450467259@nixpkgs.nixlore.dev>
In-Reply-To: <91424.rc450016667@nixpkgs.nixlore.dev>
References: <91424@nixpkgs.nixlore.dev> <91424.rc450016667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91424#discussion_r450467259
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -31,6 +31,59 @@ in
> [...]
> +            option names, use the "config" name specified in the docs.
> +            For example, to set <literal>--b2-hard-delete</literal> for a B2
> +            remote, use <literal>hard_delete = "true"</literal> in the
> +            attribute set.
> +            Warning: Secrets set in here will be world-readable in the Nix
> +            store! Consider using the <literal>rcloneConfigFile</literal>
> +            option instead to specify secret values, which will take precedence
> +            over options set here.

https://rclone.org/docs/#environment-variables reads like environment variables should set the default, but not win over command line arguments or config files.

Given rclone also supports [config file encryption](https://rclone.org/docs/#configuration-encryption), we should definitely keep `rcloneConfigFile`.

I'm not sure if we need both `rcloneConfig` and `rcloneOptions` (if they provide the same feature set). WDYT?
