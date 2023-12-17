From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: harden systemd units, add tests
Date: Sun, 17 Dec 2023 08:27:24 +0000
Message-ID: <245781.rc1429066722@nixpkgs.nixlore.dev>
In-Reply-To: <245781.rc1428926807@nixpkgs.nixlore.dev>
References: <245781@nixpkgs.nixlore.dev> <245781.rc1428926807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245781#discussion_r1429066722
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -221,6 +250,28 @@ in {
>          User = mkDefault user;
>          Group = mkDefault group;
>          ExecStart = "${pkgs.bash}/bin/bash ${./backup.sh}";
> +
> +        ReadOnlyDirectories = mkIf (!hasPrefix "/var/lib/bitwarden_rs" cfg.backupDir) [ "/var/lib/bitwarden_rs" ];

I don't remember my reason for doing this very clearly, but there's a small `!` in there. I think the idea was that the backup script should not be able to modify any of the data it's copying. But keeping backups in `/var/lib/bitwarden_rs/backup` and marking `/var/lib/bitwarden_rs` as `ReadOnly` caused issues, hence the `hasPrefix`.

It might be overkill, maybe it should be removed.
