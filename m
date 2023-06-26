From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: Support secret options
Date: Mon, 26 Jun 2023 23:57:51 +0000
Message-ID: <239713.rc1242954047@nixpkgs.nixlore.dev>
In-Reply-To: <239713.rc1241838607@nixpkgs.nixlore.dev>
References: <239713@nixpkgs.nixlore.dev> <239713.rc1241838607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239713#discussion_r1242954047
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -216,10 +224,23 @@ in
>  
>          requires = lib.optionals cfg.database.createLocally [ "postgresql.service" ];
>  
> +        path = mkIf (cfg.secretFile != null) [ pkgs.jq ];
> +
> +        # merge the two configs and prevent others from reading the result
> +        preStart = mkIf (cfg.secretFile != null) ''
> +          set -u

To make the script fail if `$CREDENTIALS_DIRECTORY` is not set instead of silently expanding to `/secretFile`, I will add a comment.
