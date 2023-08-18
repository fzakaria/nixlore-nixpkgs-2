From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: wait for network-online for timed backups
Date: Fri, 18 Aug 2023 03:24:53 +0000
Message-ID: <249726.rc1297947001@nixpkgs.nixlore.dev>
In-Reply-To: <249726.rc1297883763@nixpkgs.nixlore.dev>
References: <249726@nixpkgs.nixlore.dev> <249726.rc1297883763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249726#discussion_r1297947001
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -333,6 +333,7 @@ in
>                backup.rcloneConfig);
>              path = [ pkgs.openssh ];
>              restartIfChanged = false;
> +            wants = [ "network-online.target" ];

added
