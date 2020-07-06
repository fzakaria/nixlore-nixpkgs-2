From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: Add rclone options
Date: Mon, 06 Jul 2020 20:55:50 +0000
Message-ID: <91424.rc450475220@nixpkgs.nixlore.dev>
In-Reply-To: <91424.rc450016667@nixpkgs.nixlore.dev>
References: <91424@nixpkgs.nixlore.dev> <91424.rc450016667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91424#discussion_r450475220
X-GitHub-Login: i077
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

Yeah, that wording in their docs wasn't the best. Hopefully they'll clear things up. I agree we should keep the `rcloneConfigFile` option.

`rcloneConfig` and `rcloneOptions` provide different things:
- `rcloneOptions` was meant to control global rclone behavior, i.e. options that are listed at https://rclone.org/docs/#options. This is stuff like bandwidth limits, using checksums to compare files, etc.
- `rcloneConfig` is used to configure specific remotes, e.g. S3 access credentials, etc, i.e. stuff available in the docs for specific remote types (for example, https://rclone.org/s3/#standard-options for S3 remotes).
