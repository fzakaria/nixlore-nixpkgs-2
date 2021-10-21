From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage2: use atomic bind mounts
Date: Thu, 21 Oct 2021 16:36:04 +0000
Message-ID: <142412.rc733855775@nixpkgs.nixlore.dev>
In-Reply-To: <142412.rc733166974@nixpkgs.nixlore.dev>
References: <142412@nixpkgs.nixlore.dev> <142412.rc733166974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142412#discussion_r733855775
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -62,10 +62,7 @@ chown -f 0:30000 /nix/store
>  chmod -f 1775 /nix/store
>  if [ -n "@readOnlyStore@" ]; then
>      if ! [[ "$(findmnt --noheadings --output OPTIONS /nix/store)" =~ ro(,|$) ]]; then
> -        # FIXME when linux < 4.5 is EOL, switch to atomic bind mounts
> -        #mount /nix/store /nix/store -o bind,remount,ro
> -        mount --bind /nix/store /nix/store
> -        mount -o remount,ro,bind /nix/store
> +        mount /nix/store /nix/store -o bind,remount,ro

the currently proposed solution (rbind /nix/store in the container case) also seems a bit lacking; if a store path were bound read-write by accident we would entirely on the host store being read-only to make container store paths read-only (since remounting /nix/store read-only would not propagate to its child mounts in the container). rbinding the store is definitely good, but we should probably also remount all submounts in the container case.
