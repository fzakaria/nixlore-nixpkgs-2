From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitlab: Clean config dir, switch to puma, split PreStart script and more
Date: Thu, 25 Feb 2021 13:55:08 +0000
Message-ID: <113635.rc582850327@nixpkgs.nixlore.dev>
In-Reply-To: <113635.patch.ca725e7fcdde@nixpkgs.nixlore.dev>
References: <113635@nixpkgs.nixlore.dev> <113635.patch.ca725e7fcdde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113635#discussion_r582850327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -726,13 +739,156 @@ in {
> [...]
> +
> +        ExecStartPre = let
> +          preStartFullPrivileges = ''
> +            shopt -s dotglob nullglob
> +            set -eu
> +
> +            chown --no-dereference '${cfg.user}':'${cfg.group}' '${cfg.statePath}'/*
> +            if [[ ! -z "$(ls -A '${cfg.statePath}'/config/)" ]]; then

```suggestion
            if [[ -n "$(ls -A '${cfg.statePath}'/config/)" ]]; then
```
