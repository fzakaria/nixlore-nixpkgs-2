From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: needs gnupg in its path to sign commits
Date: Sun, 27 Nov 2022 09:13:16 +0000
Message-ID: <203183.rc1032894310@nixpkgs.nixlore.dev>
In-Reply-To: <203183.patch.6033e4e5ed28@nixpkgs.nixlore.dev>
References: <203183@nixpkgs.nixlore.dev> <203183.patch.6033e4e5ed28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203183#discussion_r1032894310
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

The `with ...` change is misleading. I know that `with` doesn't take precedence over higher `let ... in`, but anyone (including me) who'll read that in a few months will assume that `gitea` comes from `pkgs` until they find the `gitea =` expression at the top and remember scoping rules in Nix.

iow, please don't do that.
