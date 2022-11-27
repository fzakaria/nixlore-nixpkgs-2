From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: needs gnupg in its path to sign commits
Date: Sun, 27 Nov 2022 14:03:50 +0000
Message-ID: <203183.rc1032937508@nixpkgs.nixlore.dev>
In-Reply-To: <203183.rc1032894310@nixpkgs.nixlore.dev>
References: <203183@nixpkgs.nixlore.dev> <203183.rc1032894310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203183#discussion_r1032937508
X-GitHub-Login: Ma27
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

Wild guess, perhaps you need the agent up and running? But I don't really have an idea, anything interesting in the logs? Perhaps I'll get to take a look soonish.
