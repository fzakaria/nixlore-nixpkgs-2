From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: requires database
Date: Fri, 02 Jun 2023 11:13:00 +0000
Message-ID: <235365.rc1214240329@nixpkgs.nixlore.dev>
In-Reply-To: <235365.patch.b0bcc3d6d816@nixpkgs.nixlore.dev>
References: <235365@nixpkgs.nixlore.dev> <235365.patch.b0bcc3d6d816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235365#discussion_r1214240329
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -499,6 +499,7 @@ in
>      systemd.services.gitea = {
>        description = "gitea";
>        after = [ "network.target" ] ++ lib.optional usePostgresql "postgresql.service" ++ lib.optional useMysql "mysql.service";
> +      requires = lib.optional usePostgresql "postgresql.service" ++ lib.optional useMysql "mysql.service";

`lib.` is not needed
