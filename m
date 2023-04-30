From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: refactor database.createLocally
Date: Sun, 30 Apr 2023 19:27:06 +0000
Message-ID: <229159.rc1181281997@nixpkgs.nixlore.dev>
In-Reply-To: <229159.patch.fddf531c6fa3@nixpkgs.nixlore.dev>
References: <229159@nixpkgs.nixlore.dev> <229159.patch.fddf531c6fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229159#discussion_r1181281997
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -902,6 +918,7 @@ in {
>          in {
>            wantedBy = [ "multi-user.target" ];
>            before = [ "phpfpm-nextcloud.service" ];
> +          after = optional mysqlLocal "mysql.service" ++ optional pgsqlLocal "postgresql.service";

I think it's also safer to do the same for `requires`.
