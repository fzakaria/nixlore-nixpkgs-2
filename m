From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: needs gnupg in its path to sign commits
Date: Sun, 27 Nov 2022 14:55:25 +0000
Message-ID: <203183.rc1032945454@nixpkgs.nixlore.dev>
In-Reply-To: <203183.rc1032894310@nixpkgs.nixlore.dev>
References: <203183@nixpkgs.nixlore.dev> <203183.rc1032894310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203183#discussion_r1032945454
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -483,7 +483,7 @@ in
>        description = "gitea";
>        after = [ "network.target" ] ++ lib.optional usePostgresql "postgresql.service" ++ lib.optional useMysql "mysql.service";
>        wantedBy = [ "multi-user.target" ];
> -      path = [ gitea pkgs.git ];
> +      path = with pkgs; [ gitea git gnupg ];

Fixed in 6033e4e5ed285759726050faaf6f75fbdbb33b20
