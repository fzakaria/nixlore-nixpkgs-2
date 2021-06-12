From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add pre and post start options
Date: Sat, 12 Jun 2021 00:07:46 +0000
Message-ID: <126479.rc650316727@nixpkgs.nixlore.dev>
In-Reply-To: <126479.patch.c8e5b2dc182d@nixpkgs.nixlore.dev>
References: <126479@nixpkgs.nixlore.dev> <126479.patch.c8e5b2dc182d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126479#discussion_r650316727
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -254,18 +272,22 @@ in
> [...]
> -        } // optionalAttrs (backup.dynamicFilesFrom != null) {
> +        } // optionalAttrs (backup.dynamicFilesFrom != null  || backup.postStart != null) {
>            postStart = ''
> -            rm ${filesFromTmpFile}
> +            ${optionalString (backup.dynamicFilesFrom != null) ''
> +              rm ${filesFromTmpFile}
> +            ''}
> +            ${builtins.toString backup.postStart}

same, don't we need `optionalString`?
