From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/restic: rcloneConfig not applied if there is no rcloneConfigFile
Date: Mon, 13 Mar 2023 02:42:29 +0000
Message-ID: <220869.c1465425977@nixpkgs.nixlore.dev>
In-Reply-To: <220869@nixpkgs.nixlore.dev>
References: <220869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220869#issuecomment-1465425977
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.restic.backups.<name>.rcloneConfig` uses environment variables, not `.config/rclone/rclone.conf`.
So that notice (not error) you shared shouldn't matter -- like at all.

You can either read the implementation or look at `systemctl cat restic-backups-varlib.service` (assuming your backup is called `varlib`, just like you posted in your forum post) to see those environment vars.

If I had to guess, I would say you didn't [`rclone obscure`](https://rclone.org/commands/rclone_obscure/)-ed your password before.
`rclone` then de-`obscure`-ed your password wrong, which lead to http/401.

You also probably don't want to set your secrets in `rcloneConfig` anyway, because those end up world-readable in `/nix/store/`.

Excerpt from the `rcloneConfig` option description:
> [...] Warning: Secrets set in here will be world-readable in the Nix store! Consider using the `rcloneConfigFile` option instead to specify secret values separately. Note that options set here will override those set in the config file.
