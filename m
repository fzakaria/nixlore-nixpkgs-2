From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: Add rclone options
Date: Mon, 06 Jul 2020 11:29:57 +0000
Message-ID: <91424.rc450158451@nixpkgs.nixlore.dev>
In-Reply-To: <91424.rc450016667@nixpkgs.nixlore.dev>
References: <91424@nixpkgs.nixlore.dev> <91424.rc450016667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91424#discussion_r450158451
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

The environment variables essentially set the "default" value for rclone, but if it finds that value also set in the config file, rclone will use the value in the latter.

For example, if I specified `RCLONE_CONFIG_REMOTEA_TYPE=s3`, but then in the config file I had
```
[remoteA]
type=b2
```
rclone will treat `remoteA` as a B2 remote.

~~So the user can set both values, but on a conflict, the config file will win.~~

EDIT: Looks like this doesn't actually happen. I'm updating the test so that `rcloneConfig.type = "ftp"`, which would get overridden by a config file I'd add that says the type is `local`, but rclone still seems to think the remote is of type `ftp`.

EDIT 2: Okay, looks like it's the other way around. **On conflict, the env variables win.** I'll update the options and test to reflect that.
