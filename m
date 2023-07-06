From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Thu, 06 Jul 2023 16:54:52 +0000
Message-ID: <237838.rc1254696352@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1254696352
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -510,6 +572,10 @@ in
>                # Initialise the database.
>                initdb -U ${cfg.superUser} ${concatStringsSep " " cfg.initdbArgs}
>  
> +              ${optionalString (null != cfg.upgradeFrom) ''
> +                ${upgradeScript}/bin/${upgradeScript.meta.mainProgram}
> +              ''}

nit:
```suggestion
              ${optionalString (null != cfg.upgradeFrom) (getExe upgradeScript)}
```
