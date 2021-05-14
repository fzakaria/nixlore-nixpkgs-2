From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresqlBackup: allow defining multiple times to start at
Date: Fri, 14 May 2021 17:21:41 +0000
Message-ID: <123006.rc632680996@nixpkgs.nixlore.dev>
In-Reply-To: <123006.patch.21746a7c8061@nixpkgs.nixlore.dev>
References: <123006@nixpkgs.nixlore.dev> <123006.patch.21746a7c8061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123006#discussion_r632680996
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/postgresql-backup.nix b/nixos/modules/services/backup/postgresql-backup.nix
> @@ -48,7 +48,7 @@ in {
>  
>        startAt = mkOption {
>          default = "*-*-* 01:15:00";
> -        type = types.str;
> +        type = with types; (either (listOf str) str);

```suggestion
        type = with types; either (listOf str) str;
```
