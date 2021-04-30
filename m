From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: set umask for secret creation
Date: Fri, 30 Apr 2021 19:53:43 +0000
Message-ID: <121299.rc624155155@nixpkgs.nixlore.dev>
In-Reply-To: <121299.patch.02c3bd218740@nixpkgs.nixlore.dev>
References: <121299@nixpkgs.nixlore.dev> <121299.patch.02c3bd218740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121299#discussion_r624155155
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -477,47 +477,49 @@ in
> [...]
> +
> +            if [ ! -e ${secretKey} ]; then
> +                ${gitea}/bin/gitea generate secret SECRET_KEY > ${secretKey}
> +            fi
> +
> +            # Migrate LFS_JWT_SECRET filename
> +            if [[ -e ${oldLfsJwtSecret} && ! -e ${lfsJwtSecret} ]]; then
> +                mv ${oldLfsJwtSecret} ${lfsJwtSecret}

This will preserve permissions but I guess that's fine.
