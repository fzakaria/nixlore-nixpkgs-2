From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: harden systemd units, add tests
Date: Sat, 16 Dec 2023 21:15:49 +0000
Message-ID: <245781.rc1428926807@nixpkgs.nixlore.dev>
In-Reply-To: <245781.patch.f7b63db9f799@nixpkgs.nixlore.dev>
References: <245781@nixpkgs.nixlore.dev> <245781.patch.f7b63db9f799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245781#discussion_r1428926807
X-GitHub-Login: SuperSandro2000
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

Why do we only do this if the prefix is bitwarden_rs? I have changed the stateDirectory to be vaultwarden. Would this then break?
