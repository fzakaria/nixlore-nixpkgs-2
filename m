From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: Support secret options
Date: Thu, 29 Jun 2023 03:24:53 +0000
Message-ID: <239713.rc1246051966@nixpkgs.nixlore.dev>
In-Reply-To: <239713.rc1243285314@nixpkgs.nixlore.dev>
References: <239713@nixpkgs.nixlore.dev> <239713.rc1243285314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239713#discussion_r1246051966
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -216,10 +224,24 @@ in
> [...]
> +        path = mkIf (cfg.secretFile != null) [ pkgs.jq ];
> +
> +        # merge the two configs and prevent others from reading the result
> +        # if somehow $CREDENTIALS_DIRECTORY is not set we fail
> +        preStart = mkIf (cfg.secretFile != null) ''
> +          set -u
> +          umask 177
> +          jq --slurp '.[0] * .[1]' "${configFile}" "$CREDENTIALS_DIRECTORY/secretFile" > "${mergedConfig}"

While using this function can increase maintainability it makes it harder to run lemmy as  a dynamic user since we can't use `LoadCredential=` since we don't know which files will be included (unless we scan the config and search for includes, but I think this is a bit much just for using that util function).
