From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Mon, 04 Dec 2023 20:55:11 +0000
Message-ID: <105910.rc1414484658@nixpkgs.nixlore.dev>
In-Reply-To: <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r1414484658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -430,7 +439,7 @@ SSHOPTS="$NIX_SSHOPTS -o ControlMaster=auto -o ControlPath=$tmpDir/ssh-%n -o Con
>  
>  # First build Nix, since NixOS may require a newer version than the
>  # current one.
> -if [[ -n "$rollback" || "$action" = dry-build ]]; then
> +if [[ "$action" = dry-build ]]; then

```suggestion
if [ "$action" = dry-build ]; then
```
