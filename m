From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Sun, 09 Jul 2023 13:29:48 +0000
Message-ID: <237838.rc1257483659@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1257483659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -532,6 +596,13 @@ in
>              done
>  
>              if test -e "${cfg.dataDir}/.first_startup"; then
> +              if test -e "${cfg.dataDir}/.post_upgrade"; then
> +                ${optionalString cfg.analyzeAfterUpgrade ''
> +                  vacuumdb --port=${toString cfg.port} --all --analyze-in-stages
> +                ''}

```suggestion
              '' + optionalString cfg.analyzeAfterUpgrade ''
                vacuumdb --port=${toString cfg.port} --all --analyze-in-stages
              '' + ''
```
