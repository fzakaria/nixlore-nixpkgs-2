From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: allow running scripts
Date: Tue, 01 Nov 2022 13:45:16 +0000
Message-ID: <198950.rc1010447210@nixpkgs.nixlore.dev>
In-Reply-To: <198950.patch.95567a1283e6@nixpkgs.nixlore.dev>
References: <198950@nixpkgs.nixlore.dev> <198950.patch.95567a1283e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198950#discussion_r1010447210
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -141,7 +141,7 @@ in rec {
>  
>          ${workspaceDependencyLinks}
>  
> -        yarn install ${lib.escapeShellArgs (defaultYarnFlags ++ yarnFlags)}
> +        yarn install ${lib.escapeShellArgs (defaultYarnFlags ++ lib.optional "--ignore-scripts" ++ yarnFlags)}

This looks wrong, should it be `defaultYarnFlags ++ (lib.optionals ignoreScripts ["--ignore-scripts"]) ++ yarnFlags`?
