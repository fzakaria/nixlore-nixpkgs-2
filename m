From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Mon, 21 Mar 2022 04:02:12 +0000
Message-ID: <164943.rc830746471@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc830719276@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc830719276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r830746471
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -0,0 +1,342 @@
> [...]
> +        // mapAttrs' (n: v: nameValuePair "${n}.target"  (targetToUnit        n v)) cfg.targets
> +        // mapAttrs' (n: v: nameValuePair "${n}.timer"   (timerToUnit         n v)) cfg.timers
> +        // listToAttrs (map
> +                     (v: let n = escapeSystemdPath v.where;
> +                         in nameValuePair "${n}.mount" (mountToUnit n v)) cfg.mounts)
> +        // listToAttrs (map
> +                     (v: let n = escapeSystemdPath v.where;
> +                         in nameValuePair "${n}.automount" (automountToUnit n v)) cfg.automounts);

Yeah, that'd be nice! The generic-unit-ification being in what is effectively the consumer of the systemd lib seems weird.
