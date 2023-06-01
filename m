From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: requires postgres
Date: Thu, 01 Jun 2023 20:26:24 +0000
Message-ID: <235364.rc1213644969@nixpkgs.nixlore.dev>
In-Reply-To: <235364.patch.097821c67231@nixpkgs.nixlore.dev>
References: <235364@nixpkgs.nixlore.dev> <235364.patch.097821c67231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235364#discussion_r1213644969
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -65,6 +65,7 @@ in
>  
>      systemd.services.atuin = {
>        description = "atuin server";
> +      requires = [ "postgresql.service" ];
>        after = [ "network.target" "postgresql.service" ];

Should only be in requires/after, if `ATUIN_DB_URI` is pointing to a database on the same system.

Some part of the change could look like this:
```diff
-      requires = [ "postgresql.service" ];
-      after = [ "network.target" "postgresql.service" ];
+      requires = lib.optionals cfg.database.createLocally [ "postgresql.service" ];
+      after = [ "network.target" ] ++ lib.optionals cfg.database.createLocally [ "postgresql.service" ];
```
