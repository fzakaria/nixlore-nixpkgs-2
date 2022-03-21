From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Mon, 21 Mar 2022 02:32:58 +0000
Message-ID: <164943.rc830719276@nixpkgs.nixlore.dev>
In-Reply-To: <164943.patch.7ebb4ebe404a@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.patch.7ebb4ebe404a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r830719276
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

This feels pretty repetitive but it does keep the code simpler vs. a higher level approach. Not sure what to make of that.
