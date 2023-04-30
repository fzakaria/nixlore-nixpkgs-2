From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: refactor database.createLocally
Date: Sun, 30 Apr 2023 19:52:31 +0000
Message-ID: <229159.rc1181285286@nixpkgs.nixlore.dev>
In-Reply-To: <229159.rc1181281997@nixpkgs.nixlore.dev>
References: <229159@nixpkgs.nixlore.dev> <229159.rc1181281997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229159#discussion_r1181285286
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -902,6 +918,7 @@ in {
>          in {
>            wantedBy = [ "multi-user.target" ];
>            before = [ "phpfpm-nextcloud.service" ];
> +          after = optional mysqlLocal "mysql.service" ++ optional pgsqlLocal "postgresql.service";

Nice catch
