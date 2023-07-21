From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 21 Jul 2023 18:01:17 +0000
Message-ID: <237838.rc1270945866@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1270945866
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -531,7 +657,14 @@ in
>                  sleep 0.1
>              done
>  
> -            if test -e "${cfg.dataDir}/.first_startup"; then
> +            if [ -e "${cfg.dataDir}/.first_startup" ]; then
> +              if [ -e "${cfg.dataDir}/.post_upgrade" ]; then
> +                '' + optionalString cfg.analyzeAfterUpgrade ''

This looks odd to me (terminating the multiline string at a different indentation level etc). What's wrong with `${optionalString cfg.analyzeAfterUpgrade ''\n`?
