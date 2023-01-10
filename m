From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: small enhancements
Date: Tue, 10 Jan 2023 23:07:11 +0000
Message-ID: <204386.rc1066431057@nixpkgs.nixlore.dev>
In-Reply-To: <204386.rc1049877972@nixpkgs.nixlore.dev>
References: <204386@nixpkgs.nixlore.dev> <204386.rc1049877972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204386#discussion_r1066431057
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -270,12 +286,17 @@ in
>  
>    config = {
>      warnings = mapAttrsToList (n: v: "services.restic.backups.${n}.s3CredentialsFile is deprecated, please use services.restic.backups.${n}.environmentFile instead.") (filterAttrs (n: v: v.s3CredentialsFile != null) config.services.restic.backups);
> +    assertions = mapAttrsToList (n: v: {
> +      assertion = (v.repository == null) != (v.repositoryFile == null);
> +      message = "services.restic.backups.${n}: exactly one of repository and repositoryFile should be set";

Done.
