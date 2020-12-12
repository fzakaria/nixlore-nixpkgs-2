From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacula: fix for #89057 - systemd and bacula fight
Date: Sat, 12 Dec 2020 02:54:25 +0000
Message-ID: <106689.rc541483911@nixpkgs.nixlore.dev>
In-Reply-To: <106689.patch.f7cd2c0ee3fd@nixpkgs.nixlore.dev>
References: <106689@nixpkgs.nixlore.dev> <106689.patch.f7cd2c0ee3fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106689#discussion_r541483911
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -517,23 +533,23 @@ in {
>        after = [ "network.target" "postgresql.service" ];
>        description = "Bacula Director Daemon";
>        wantedBy = [ "multi-user.target" ];
> -      path = [ pkgs.bacula ];
> +      path = [ pkgs.bacula pkgs.gawk pkgs.mtx pkgs.mt-st pkgs.su ];

As above, but the director daemon also needs to be able to su to postgres to configure the database for the first time.
