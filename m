From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage2: use atomic bind mounts
Date: Wed, 20 Oct 2021 21:41:18 +0000
Message-ID: <142412.rc733166974@nixpkgs.nixlore.dev>
In-Reply-To: <142412.patch.e629023c0742@nixpkgs.nixlore.dev>
References: <142412@nixpkgs.nixlore.dev> <142412.patch.e629023c0742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142412#discussion_r733166974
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

this should be `bind,ro`, otherwise it only works when `/nix/store` is already a mountpoint. interestingly linux even today (running 5.14.8 here) ignores the `ro` in `ro,bind` at first, but mount itself then follows up with a `bind,remount,ro` of its own to get a read-only mount. not sure when mount started doing that.
