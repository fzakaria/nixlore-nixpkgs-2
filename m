From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: needs gnupg in its path to sign commits
Date: Sun, 27 Nov 2022 12:42:37 +0000
Message-ID: <203183.rc1032924895@nixpkgs.nixlore.dev>
In-Reply-To: <203183.rc1032894310@nixpkgs.nixlore.dev>
References: <203183@nixpkgs.nixlore.dev> <203183.rc1032894310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203183#discussion_r1032924895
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

Thank you for the feedback, will fix.
I tested this change and sadly `gnupg` core dumps with signal 31 `SIGSYS` when `gitea` tries to use it (e.g. creating a merge commit). Do you have an idea what we might be missing?
