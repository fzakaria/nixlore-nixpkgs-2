From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacula: fix for #89057 - systemd and bacula fight
Date: Sat, 12 Dec 2020 02:53:30 +0000
Message-ID: <106689.rc541483788@nixpkgs.nixlore.dev>
In-Reply-To: <106689.patch.f7cd2c0ee3fd@nixpkgs.nixlore.dev>
References: <106689@nixpkgs.nixlore.dev> <106689.patch.f7cd2c0ee3fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106689#discussion_r541483788
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -502,7 +518,7 @@ in {
>        after = [ "network.target" ];
>        description = "Bacula Storage Daemon";
>        wantedBy = [ "multi-user.target" ];
> -      path = [ pkgs.bacula ];
> +      path = [ pkgs.bacula pkgs.gawk pkgs.mtx pkgs.mt-st ];

Packages needed for the daemons to access the tape device utilities.
mt-st operate the drive.
mtx operates the robot.
