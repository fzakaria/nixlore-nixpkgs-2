From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: rename s3CredentialsFile to environmentFile
Date: Fri, 22 Oct 2021 15:41:44 +0000
Message-ID: <136032.rc734653627@nixpkgs.nixlore.dev>
In-Reply-To: <136032.patch.f9f059bc40c4@nixpkgs.nixlore.dev>
References: <136032@nixpkgs.nixlore.dev> <136032.patch.f9f059bc40c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136032#discussion_r734653627
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -212,6 +223,7 @@ in
>    };
>  
>    config = {
> +    warnings = mapAttrsToList (n: v: "services.restic.backups.${n}.s3CredentialsFile will be deprecated, please use services.restic.backups.${n}.environmentFile instead.") (filterAttrs (n: v: v.s3CredentialsFile != null) config.services.restic.backups);

Nit:

```suggestion
    warnings = mapAttrsToList (n: v: "services.restic.backups.${n}.s3CredentialsFile is deprecated, please use services.restic.backups.${n}.environmentFile instead.") (filterAttrs (n: v: v.s3CredentialsFile != null) config.services.restic.backups);
```
